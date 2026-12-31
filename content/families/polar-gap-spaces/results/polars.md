---
name: The two ideals of converging sets
order: 1
status: lean
lean: TopologyByExample.Alpha.PolarGap.dual_orth
---
## Statement

The [ideals](../index.md) satisfy $J^\perp=I$.
A countably infinite subset of $\mathbb N$ converges to $p$ exactly
when it belongs to $I$, and to $q$ exactly when it belongs to $J$.

## Proof

Each $A_\alpha$ belongs to $J$ by the definition of $I$. Each
$B_\alpha$ belongs to $I$ since $A_\beta$ and $B_\alpha$ are almost
contained in the disjoint layers at $\max(\alpha,\beta)$.
A set in $J^\perp$ meets every $A_\alpha$ only finitely and so belongs
to $I$. Every member of $I$ meets every member of $J$ only finitely,
giving the reverse inclusion.

A set converges to $p$ if every basic neighbourhood of $p$ omits
only finitely many of its points. For a subset of $\mathbb N$ this
means membership in $J^\perp=I$. At $q$ it means membership in
$I^\perp=J$. $\blacksquare$
