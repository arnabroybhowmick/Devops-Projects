Task 1 — Bash Environment & Workspace Setup
Goal
Verify that Bash is available on your system and create a clean workspace for this assignment.

Commands
echo $SHELL

bash --version

mkdir -p bash-script-assignment

cd bash-script-assignment

mkdir -p scripts

pwd

ls -lh

Task 2 — Your First Bash Script
Goal
Create your first Bash script, make it executable, and run it from the terminal.
Add the following content:

#!/bin/bash
 
echo "Welcome to my first Bash script"
echo "Full Name: <Your Full Name>"
echo "Today is:"
date
Press 'Esc' and type `:wq!`

chmod +x first-script.sh

ls -l first-script.sh
Task 3 — Variables: User Information Script
Goal
Use variables to store and display user-related information.
Commands
cd ~/bash-script-assignment/scripts

vi user-info.sh

Add the following content:

#!/bin/bash
 
full_name="<Your Full Name>"
course_name="Linux and Bash Scripting"
topic_name="Bash Script Section"
learning_goal="I am learning how to automate Linux tasks using Bash scripts"
 
echo "Full Name: $full_name"
echo "Course Name: $course_name"
echo "Topic Name: $topic_name"
echo "Learning Goal: $learning_goal"
Press 'Esc' and type `:wq!`

chmod +x user-info.sh

ls -l user-info.sh

./user-info.sh
Task 4 — Arrays & Loops: Tools Checklist Script
Goal
Use arrays and loops to print a checklist of tools or commands used in Bash scripting.

Commands
cd ~/bash-script-assignment/scripts

nano tools-checklist.sh

Add the following content:

#!/bin/bash
 
full_name="<Your Full Name>"
 
tools=("bash" "nano" "chmod" "echo" "ls" "pwd")
 
echo "Full Name: $full_name"
echo "Bash Tools Checklist:"
echo "----------------------"
 
for tool in "${tools[@]}"
do
    echo "Tool available for practice: $tool"
done
Run Ctrl+O, press `Enter`, Ctrl+X to Exit

chmod +x tools-checklist.sh

ls -l tools-checklist.sh

./tools-checklist.sh
Task 5 — Loops: Number Counter Script
Goal
Use loops to repeat a task multiple times.

Task 6 — Files & Conditionals: File Validation Script
Goal
Use file checks and conditionals to verify whether files and directories exist.

Commands
cd ~/bash-script-assignment

mkdir -p test-folder

touch test-folder/student-info.txt

cd scripts

nano file-check.sh

Add the following content:

#!/bin/bash
 
full_name="<Your Full Name>"
directory_path="../test-folder"
file_path="../test-folder/student-info.txt"
 
echo "Full Name: $full_name"
echo "Starting file and directory validation..."
 
if [ -d "$directory_path" ]
then
    echo "Directory exists: $directory_path"
else
    echo "Directory does not exist: $directory_path"
fi
 
if [ -f "$file_path" ]
then
    echo "File exists: $file_path"
else
    echo "File does not exist: $file_path"
fi
Run Ctrl+O, press `Enter`, Ctrl+X to Exit

chmod +x file-check.sh

ls -l file-check.sh

./file-check.sh
Task 7 — Conditionals: Pass or Retry Script
Goal
Use if-else conditionals to make decisions based on a variable value.

Commands
cd ~/bash-script-assignment/scripts

nano score-check.sh

Add the following content:

#!/bin/bash
 
full_name="<Your Full Name>"
score=85
 
echo "Full Name: $full_name"
echo "Score: $score"
 
if [ "$score" -ge 70 ]
then
    echo "Result: Pass"
else
    echo "Result: Retry"
fi
Run Ctrl+O, press `Enter`, Ctrl+X to Exit

chmod +x score-check.sh

ls -l score-check.sh

./score-check.sh

Now edit the score value:

nano score-check.sh

Change:

score=85
To:

score=55
Run Ctrl+O, press `Enter`, Ctrl+X to Exit

Run again:

./score-check.sh
Task 8 — Functions: Final Bash Automation Script
Goal
Create a final Bash script using functions to organize reusable code.
Commands
cd ~/bash-script-assignment/scripts

nano final-automation.sh

Add the following content:

#!/bin/bash
 
full_name="<Your Full Name>"
assignment_name="Bash Script Automation Drill"
directory_path="../test-folder"
file_path="../test-folder/student-info.txt"
 
tools=("bash" "nano" "chmod" "echo" "ls" "pwd")
 
print_header() {
    echo "===================================="
    echo "$assignment_name"
    echo "===================================="
}
 
print_user_details() {
    echo "Full Name: $full_name"
    echo "Assignment: $assignment_name"
}
 
check_files() {
    echo "Checking required files and directories..."
 
    if [ -d "$directory_path" ]
    then
        echo "Directory check passed: $directory_path"
    else
        echo "Directory check failed: $directory_path"
    fi
 
    if [ -f "$file_path" ]
    then
        echo "File check passed: $file_path"
    else
        echo "File check failed: $file_path"
    fi
}
 
print_tools() {
    echo "Printing tools checklist..."
 
    for tool in "${tools[@]}"
    do
        echo "Tool: $tool"
    done
}
 
print_header
print_user_details
check_files
print_tools
 
echo "Final Bash automation script completed"
Run Ctrl+O, press `Enter`, Ctrl+X to Exit

chmod +x final-automation.sh

ls -l final-automation.sh

./final-automation.sh

./first-script.sh
