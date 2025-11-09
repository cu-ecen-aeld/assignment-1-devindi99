filesdir=$1
searchstr=$2
if [ "$#" -lt 2 ]
then
  echo "Error: Number of arguements expected: 2 got $#."
  exit 1

fi
if [ -d "$filesdir" ]
then
  echo "$filesdir is a directory"
else
  echo "$filesdir does not represent a directory on the filesystem" 
  exit 1
fi

file_count=$(find "$filesdir" -maxdepth 1 -type f | wc -l)
matching_lines_count=$(grep -r "$searchstr" | wc -l) 


echo "The number of files are $file_count and the number of matching lines are $matching_lines_count"
