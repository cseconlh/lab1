# make symbolic link
find /home/cs50/COVID-19 -name "vaccine_data_us.csv"
ln -s /home/cs50/COVID-19/data_tables/vaccine_data/us_data/archive/hourly/vaccine_data_us.csv ~/lab1/vaccine_data_us.csv

# print header
head -n 1 vaccine_data_us.csv

# print header one per line
head -n 1 vaccine_data_us.csv | tr ',' '\n'

# print New Hampshire lines
grep "New Hampshire" vaccine_data_us.csv

# print Province_State and Doses_admin of "All" lines
grep ",All," vaccine_data_us.csv | cut -d',' -f2,10

# print only top 10 Doses-admin dec
grep ",All," vaccine_data_us.csv | cut -d',' -f2,10 | sort -t',' -k2 -nr | head -n 10

# put in Markdown 'table' format
grep ",All," vaccine_data_us.csv | cut -d',' -f2,10 | sort -t',' -k2 -nr | head -n 10 | sed 's/^/|/' |  sed 's/$/|/' | tr ',' '|'
