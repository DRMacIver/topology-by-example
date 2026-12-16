---
name: Finite torsion-free fundamental groups give semilocal simple connectedness
kind: implication
hypotheses: [finite-fundamental-group, torsion-free-fundamental-group]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.LocalHomotopy.semiSimple_of_finite_torsionFree
---
## Statement

If every fundamental group of $X$ is [finite](../properties/finite-fundamental-group.md)
and [torsion-free](../properties/torsion-free-fundamental-group.md),
then $X$ is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

For $x\in X$, every element of $\pi_1(X,x)$ has finite order and hence is
the identity. Every loop based at $x$ therefore contracts through loops
based at $x$. Take $X$ itself as the neighbourhood of $x$. $\blacksquare$
