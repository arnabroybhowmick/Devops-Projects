SSH times out: use the new public IP address. Your own IP may also have changed, so set the SSH rule to My IP again.

You see the old page or “Welcome to nginx!”: the copy in Step  did not work. Check ls -l /var/www/html, and reload the browser with Shift pressed.

A white page: run ls /var/www/html/static and sudo tail -n 20 /var/log/nginx/error.log. Often only index.html was copied, and the static folder is missing.

403 Forbidden: run the chown and chmod commands from Step again.

“Your Full Name” is still on the page: you changed App.js after the build. Run npm run build again, and repeat Step 6.

/about shows 404 Not Found: the try_files line is missing. Check the settings, then sudo nginx -t and restart.

npm install stops with an error: read the last lines. Check the free space with df -h / and the memory with free -h.

For more help, see the troubleshooting guide, or ask in the course Q&A with the question template and the exact error copied as text.
