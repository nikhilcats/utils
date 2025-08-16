#!/bin/zsh

##################################################
# Author nikhilcats
# Email nikhilcats1@gmail.com
##################################################

# Install and configure credentials with Github CLI
# Link (Working on Aug 15 2025)
# https://cli.github.com/

# This script will set the visibility of
# EVERY user owned repo [user]/[repository]
# to private. Use at your own discretion.

echo "USE AT YOUR OWN DISCRETION!!!!!!\n"
echo "After configuring Github CLI with your credentials, this script \
will set all of your user owned repositories to private. Please use \
with caution.\n\n"

for repo in $(gh repo list --source | cut -f1)
do
    echo "Attempting to make $repo private...\n\n"
    gh repo edit $repo --accept-visibility-change-consequences \
    --visibility private
    echo "\n"
done

echo "Script finished"