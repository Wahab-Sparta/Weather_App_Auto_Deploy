echo "Updating list of packages available..."
sudo apt update -y
echo "Update completed."
echo "Installing newer versions of installed packages..."
sudo apt upgrade -y
echo "Installations completed."
echo "Pulling Weather app from Git"
git clone https://github.com/Wahab-Sparta/Weather_API
echo "Cloned Weather App"
echo "Installing NGINX..."
sudo apt install nginx -y
echo "NGINX installed."
echo "Installing Python..."
sudo apt install pythonpy -y
echo "Installed Python."
echo "Installing Flask..."
sudo apt install python3-flask -y
echo "Installed Flask."
echo "Installing Gunicorn..."
sudo apt install gunicorn -y
echo "Installed Gunicorn"
echo "Redirecting all Port 80 traffic to Port 5000"
sudo cp /etc/nginx/sites-available/default /etc/nginx/sites-available/default.backup
sudo sed -i 's|try_files \$uri \$uri/ =404;|proxy_pass http://localhost:5000;|' /etc/nginx/sites-available/default
echo "Restarting NGINX..." 
sudo systemctl restart nginx
echo "NGINX restarted."
echo "Installing PM2..."
curl -sL https://deb.nodesource.com/setup_20.x -o nodesource_setup.sh
sudo bash nodesource_setup.sh
sudo apt install nodejs -y
cd Weather_API
sudo apt install npm install
sudo npm install pm2 -g
echo "Installed PM2"
echo Enter your API key: 
read api_key
echo Saved your API key to "weather_api_key"
touch weather_api_key
echo $api_key > weather_api_key
pm2 start "gunicorn --bind 0.0.0.0:5000 get_weather_api:app" --name weather-app