---
name: Semilocal simple connectivity descends from the uniquely homogeneous extension
kind: general
concerns:
  properties: [uniquely-homogeneous, semilocally-simply-connected]
status: lean
lean: TopologyByExample.RigidStarTree.semiSimple
---
## Statement

If the [uniquely homogeneous extension](uniquely-homogeneous-extension.md)
of a nonempty $T_1$ space $X$ is
[semilocally simply connected](../properties/semilocally-simply-connected.md),
then so is $X$.

## Proof

Given $x\in X$, take a neighbourhood of $i(x)$ in the extension whose
loops based at $i(x)$ contract in the extension. Its inverse image
under $i$ is a neighbourhood of $x$. Every loop based at $x$ in this
inverse image becomes nullhomotopic under $i$ and therefore already
contracts in $X$, since the
[induced homomorphism on fundamental groups](uniquely-homogeneous-fundamental-group.md)
is injective. $\blacksquare$
