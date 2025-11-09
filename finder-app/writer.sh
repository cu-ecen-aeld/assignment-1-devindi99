writefile=$1
writestr=$2
# Extract the directory path
DIR_PATH=$(dirname "$writefile")

# Create the directory path if it doesn't exist
mkdir -p "$DIR_PATH"
if [ "$#" -lt 2 ]
then 
  echo "Expected number of arguements 2, got $#"
  exit 1
fi
echo "$writestr" > $writefile || echo "Failed to create file" && exit 1 
exit 0
