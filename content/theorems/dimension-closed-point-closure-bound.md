---
name: A lower bound for dimension from disjoint closed sets meeting one point closure
kind: general
concerns: {properties: [dim-at-most-one]}
status: lean
lean: TopologyByExample.CoveringDimLe.closed_bound
---
## Statement

Suppose $X$ has covering dimension at most $n$, so every finite open
cover has an open shrinking of multiplicity at most $n+1$. At most
$n+1$ pairwise disjoint closed sets can meet the closure of a single
point of $X$.

## Proof

Let $K_1,\ldots,K_m$ be such sets, with $m>0$, and take
$y_i\in K_i\cap\overline{\{x\}}$ for every $i$. The open sets
\[
U_i=X\setminus\bigcup_{j\ne i} K_j
\]
cover $X$, since every point lies in at most one $K_j$.
Each $y_i$ belongs only to $U_i$, so in any open shrinking $(V_i)$
it must belong to $V_i$. Every neighbourhood of $y_i$ contains $x$,
whence $x$ belongs to all $m$ members of the shrinking. This gives
$m\le n+1$.
