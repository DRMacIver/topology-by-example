---
value: false
status: lean
lean: TopologyByExample.CompactTests.supercontinuum
---
Write $I$ for the uncountable index set. Let $A_n$ consist of the
functions $f$ with $f(i)>n$ except on at most $n$ coordinates.
Each $A_n$ is closed, since $n+1$ coordinates witness failure. Zero
belongs to none of them but lies in the closure of their union. To
match zero on $n$ prescribed coordinates, put $n+1$ everywhere else.

On a compact subset $K$ each coordinate has finite range. Choose
a bound for each coordinate. Since $I$ is uncountable, infinitely
many coordinates have the same bound $N$. Thus $K$ misses $A_n$
for every $n\ge N$. The union of the $A_n$ therefore has closed
trace on $K$ despite failing to be closed. $\blacksquare$
