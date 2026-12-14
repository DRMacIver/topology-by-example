---
name: Simply connected aspherical CW-complexes are contractible
kind: implication
hypotheses:
- cw-complex
- simply-connected
- aspherical
conclusion: contractible
status: lean
lean: TopologyByExample.CWComplexes.cw_simplyConnected_aspherical_contractible
---
## Statement

Every [simply connected](../properties/simply-connected.md)
[aspherical](../properties/aspherical.md) [CW-complex](../properties/cw-complex.md)
is [contractible](../properties/contractible.md).

## Proof

Simply connected spaces are nonempty, so we may fix a point $p$ of the complex $X$. We construct a homotopy from the identity to the
constant map at $p$, extending it one skeleton at a time. On the $n$-skeleton it will
be constant at $p$ from time $t_n = 1 - 2^{-(n+1)}$ onwards. On the vertices choose
paths to $p$ that arrive by time $t_0$.

Suppose the homotopy is defined on the $(n-1)$-skeleton. For each $n$-cell, pull
the homotopy back along the attaching map to $S^{n-1}$. By the homotopy extension
property of $(D^n,S^{n-1})$, it extends up to time $t_{n-1}$ over $D^n$, starting
with the characteristic map. At that time the disk maps its boundary to $p$.
The resulting element of $\pi_n(X,p)$ is zero by simple connectivity for $n=1$
and asphericity for $n\ge 2$. Thus we can deform the disk map to the constant
map at $p$ relative to its boundary during $[t_{n-1},t_n]$ and leave it there.

These choices agree on the attaching sets. The resulting map $X\to C([0,1],X)$
with the compact-open topology is continuous after composition with every
characteristic map, hence continuous by the weak topology. Evaluation gives
the required homotopy. $\blacksquare$
