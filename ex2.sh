
#!/bin/bash

# Exercise 2(a): Remove metadata and commas
grep -v '^#' data.csv | sed 's/,//g' > data.txt

# Exercise 2(b): Count all even numbers
awk '{
    for (i=1; i<=NF; i++) {
        if ($i % 2 == 0)
            count++
    }
}
END {
    print "Total even numbers:", count
}' data.txt

awk '{
     distance = sqrt($1*$1 + $2*$2 + $3*$3)
     threshold = 100 * sqrt(3) / 2

     if (distance > threshold)
         greater++
     else if (distance < threshold)
         smaller++
     else
         equal++
}
END {
    print "Entries with distance greater than threshold:", greater
    print "Entries with distance smaller than threshold:", smaller
    print "Entries equal to threshold:", equal
}' data.txt

# Exercise 2(d): Create n divided copies of data.txt

n=$1

if [[ ! "$n" =~ ^[1-9][0-9]*$ ]]; then
    echo "Please provide a positive integer."
    echo "Usage: bash ex2.sh n"
    exit 1
fi

for ((i=1; i<=n; i++))
do
    awk -v divisor="$i" '{
        for (j=1; j<=NF; j++) {
            printf "%g", $j/divisor
            if (j<NF) printf " "
        }
        printf "\n"
    }' data.txt > "data_${i}.txt"
done

echo "Created $n divided copies successfully."

