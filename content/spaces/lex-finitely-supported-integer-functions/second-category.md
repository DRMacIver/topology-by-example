---
value: false
status: lean
lean: TopologyByExample.IntegerGroup.isMeagre_univ
lean_proof: "fun h => h TopologyByExample.IntegerGroup.isMeagre_univ"
---
For each $n$ let $F_n$ be the set of functions whose values are all at most $n$. It is closed: if $x(\alpha) > n$, then the neighbourhood of $x$ consisting of the points agreeing with $x$ on $[0, \alpha]$ misses $F_n$. It has empty interior: every neighbourhood of a point contains all points agreeing with it on some countable initial segment $[0, \beta]$, and changing the value at an ordinal beyond $\beta$ to $n + 1$ gives such a point outside $F_n$. Every function has finite support, so it has a largest value and lies in some $F_n$. So the space is the union of the nowhere dense sets $F_n$. $\blacksquare$
