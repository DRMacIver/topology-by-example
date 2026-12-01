---
name: Disjoint closed sets have disjoint compactification hulls
kind: general
status: lean
lean: TopologyByExample.disjoint_stoneCech_hulls
---
## Statement

Let $X$ be normal, and let $A,B\subseteq X$ be disjoint closed sets. Under the canonical map $j:X\to\beta X$, the closures of $j(A)$ and $j(B)$ are disjoint.

## Proof

Choose a continuous $f:X\to[0,1]$ equal to zero on $A$ and one on $B$. Its extension to $\beta X$ remains zero on the closure of $j(A)$ and one on the closure of $j(B)$. No point belongs to both closures. $\blacksquare$
