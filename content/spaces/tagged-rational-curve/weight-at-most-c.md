---
value: true
status: lean
lean: TopologyByExample.TaggedRationalCurve.weightAtMostContinuum
---
## Proof

The finite boxes with rational endpoints form a base of size at most
$\mathfrak c$ for the subspace $N$ of $\mathbb R^{\mathbb R}$.
Keep these boxes, and for each $x\in N_1$ and each box $V$ containing $x$
add $V\cup\{\ell_x,c(x),d_x\}$. Include also the isolated singletons
and the whole space. These sets form a base by the definition of the
topology. There are [at most $\mathfrak c$ points](cardinality-at-most-c.md),
so the base has size at most $\mathfrak c\cdot\mathfrak c=\mathfrak c$.
$\blacksquare$
