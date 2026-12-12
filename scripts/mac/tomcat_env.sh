# ========== Local Tomcat location ==========

# Shared settings for the other scripts in this directory. Edit TOMCAT_HOME
# to match where Tomcat 11 is installed on this computer. Examples:
#   Homebrew on Apple Silicon:  /opt/homebrew/opt/tomcat
#   Homebrew on Intel:          /usr/local/opt/tomcat@11
TOMCAT_HOME=/opt/homebrew/opt/tomcat

CATALINA="$TOMCAT_HOME/bin/catalina"
WEBAPPS_DIR="$TOMCAT_HOME/libexec/webapps"
LOGS_DIR="$TOMCAT_HOME/libexec/logs"
WORK_DIR="$TOMCAT_HOME/libexec/work/Catalina/localhost"
