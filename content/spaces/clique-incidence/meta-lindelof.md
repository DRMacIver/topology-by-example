---
value: true
status: lean
lean: TopologyByExample.ScottCliqueIncidence.metaLindelofSpace
---
Write $[w]$ for the set of binary sequences beginning with the word
$w$. If $i<j$, their prefixes through the first differing digit give
cylinders about $i$ and $j$ with every member of the first smaller
than every member of the second.

Every clique $C$ is countable. Indeed, if $i\in C$ has a larger
element in $C$, let $j$ be the least such element in the well-order
$\prec$. Since the orders agree on $C$, the cylinder about $i$ just
described contains no member of $C$ larger than $i$. If $i$ is greatest
in $C$, take the empty prefix. Thus every $i\in C$ is the greatest
member of $C\cap[w]$ for some word $w$, and there are only countably
many words.

For every test $(w,C)$ the labels $i$ with $(w,C)\in P_{i,0}$ belong
to $C$. Hence the constant threshold zero satisfies the
[point-countable refinement criterion](../../theorems/scott-incidence-covers.md).
$\blacksquare$
