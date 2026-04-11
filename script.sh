#!/bin/bash

echo "Running script..."

# Create report
mkdir -p report

echo "<html>" > report/index.html
echo "<head><title>Build Report</title></head>" >> report/index.html
echo "<body>" >> report/index.html
echo "<h1>Build Successful</h1>" >> report/index.html
echo "<p>Date: $(date)</p>" >> report/index.html
echo "</body></html>" >> report/index.html
