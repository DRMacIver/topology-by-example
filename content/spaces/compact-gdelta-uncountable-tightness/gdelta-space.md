---
value: true
status: lean
lean: instance
---
For a closed set $C$, put $C_n=\{x:(x,n)\in C\}$. This is closed in
$X$, so [it is a countable intersection of open sets](../initial-chains/gdelta-space.md),
say $C_n=\bigcap_k U_{nk}$. For each $n,k$ take the open set
$$
\{p\}\cup (U_{nk}\times\mathbb N)
  \cup \bigl(X\times(\mathbb N\setminus\{n\})\bigr).
$$
Indeed, this set contains the basic neighbourhood of $p$ obtained by
discarding just level $n$, and its trace on the product is open.
The intersection over $n,k$ is $C\cup\{p\}$. If $p\notin C$, intersect
once more with the open product. $\blacksquare$
