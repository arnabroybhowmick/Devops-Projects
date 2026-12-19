Step 1: Connect to your server
Start my-first-server in the EC2 console, and use its new public IPv4 address. Then connect:

ssh my-first-server
Check: you see the prompt of your server, for example ubuntu@ip-172-31-3-89:~$.

Step 2: Install Node.js, npm and Nginx
sudo apt update
sudo apt install -y nodejs npm nginx
This can take a few minutes on a small server. In our test, it took about four minutes.

node -v
npm -v
systemctl status nginx
Check: node -v and npm -v show a version number, and Nginx is active (running). Press q to leave the status page.
Command:

ssh my-first-server

Expected result: Successfully connected to the EC2 instance and accessed the Ubuntu terminal.
Scenario 3: Downloading the React Application

Objective: Clone the application repository from GitHub.

Commands:

cd ~
git clone https://github.com/arnabroybhowmick/my-react-app.git
cd my-react-app

Scenario 4: Customizing the React Application

Objective: Personalize the application by adding my name and deployment date.

Command:

nano src/App.js
Saved the changes using Ctrl + O and exited using Ctrl + X.

Verification:

grep -n "Deployed by\|Date:" src/App.js
Scenario 5: Installing Dependencies and Building the Application

Objective: Install project dependencies and generate the production build.

Commands:

npm install
npm run build

Verification:

ls build

Expected result: The production build is generated successfully, containing index.html and the static directory.
Scenario 5: Installing Dependencies and Building the Application

Objective: Install project dependencies and generate the production build.

Commands:

npm install
npm run build

Verification:

ls build

Expected result: The production build is generated successfully, containing index.html and the static directory.

Screenshot 5: Successful npm build and build directory contents.

Scenario 6: Deploying the Build to Nginx

Objective: Copy the production build into the Nginx web root.

Commands:

sudo rm -rf /var/www/html/*
sudo cp -r build/* /var/www/html/
sudo chown -R www-data:www-data /var/www/html
sudo chmod -R 755 /var/www/html

Verification:

ls -l /var/www/html

Expected result: The Nginx web directory contains index.html and the static folder.
