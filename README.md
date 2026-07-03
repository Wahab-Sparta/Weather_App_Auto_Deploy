# Weather_App_Auto_Deploy
The weather_auto.sh file in this repo will deploy a Python Flask API that takes a UK postcode, finds the co-ordinates and returns the live weather for that area.

### Dependencies

This app will need to use:
 - Python
 - Flask
 - PM2
 - Gunicorn
 - NGINX

To run this you will need an API key from https://openweathermap.org

To run this you can create an AWS EC2 instance using Ubuntu 24.04.
In your security group, create 3 inbound rules:
 - Port 22: SSH | Your IP
 - Port 80: HTTP | 0.0.0.0/0 | Open for everyone
 - Port 5000: App | 0.0.0.0/0 | To access the app, open for everyone

Port 5000 is open specifically for Flask.
Port 80 is open to reverse proxy to using NGINX

Below will explain what the file does once it runs.

## Step 1

```
sudo apt update -y
sudo apt upgrade -y
```
Updates the list of packages available to you in linux and installs newer versions of current installed packages.

## Step 2
```
git clone https://github.com/Wahab-Sparta/Weather_API
```
Retrieves the Weather App files needed to run the app

## Step 3
```
sudo apt install nginx -y
sudo apt install pythonpy -y
sudo apt install python3-flask -y
sudo apt install gunicorn -y
```
These commands will install the dependencies NGINX, Python, Flask, Gunicorn.
- Flask is the web framework the app is built on
- Gunicorn is a production-ready Python WSGI HTTP server which acts like a bridge between the web application and a web server
- NGINX is a web server/reverse proxy/load balancer. We will be using it for it's reverse proxy capabilities

## Step 4
```
sudo cp /etc/nginx/sites-available/default /etc/nginx/sites-available/default.backup
sudo sed -i 's|try_files \$uri \$uri/ =404;|proxy_pass http://localhost:5000;|' /etc/nginx/sites-available/default
sudo systemctl restart nginx
```
These commands will:
1. Create a copy of the default file for safekeeping
2. Redirect any incoming traffic from port 80 and redirect it to port 5000 
3. Restart NGINX

## Step 5
```
curl -sL https://deb.nodesource.com/setup_20.x -o nodesource_setup.sh
sudo bash nodesource_setup.sh
sudo apt install nodejs -y
cd Weather_API
sudo apt install npm install
sudo npm install pm2 -g
```
These commands are needed to install PM2. It will need Node.js to install npm which is needed to install PM2.

PM2 is a process manager primarily used for Node.js applications, but we are using it for a python application.

## Step 6
```
echo Enter your API key: 
read api_key
echo Saved your API key to "weather_api_key"
touch weather_api_key
echo $api_key > weather_api_key
```
These commands will prompt the user to enter their OpenWeatherMap api key which will store it in a file accessible by the web app.

## Step 7
```
pm2 start "gunicorn --bind 0.0.0.0:5000 get_weather_api:app" --name weather-app
```
This will run the application using PM2 and Gunicorn. Alone, Gunicorn will run on the terminal, so we will not be able to use the terminal while the app is running. To workaround that we use PM2, so the application will run in the background.

We bind it to 0.0.0.0 so all requests are able to come in. We also use port 5000 since that is the default port for Flask.