---
name: 'Nonvanishing of first homology over prime fields from partial lifts'
kind: general
concerns:
  properties: [partial-lifts, path-connected, finitely-generated-fundamental-group, trivial-first-homology]
status: lean
lean: TopologyByExample.LiftedGroups.first_mod
---
## Statement

Let $X$ be a nonempty [path connected](../properties/path-connected.md) space with
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md)
admitting [partial lifts](../properties/partial-lifts.md).
If its [first integral homology](../properties/trivial-first-homology.md) is nonzero,
then $H_1(X;\mathbb F_p)\ne 0$ for every prime $p$.

## Proof

Fix $x\in X$. By [local freeness](partial-lifts-locally-free.md),
$\pi_1(X,x)$ is free. Its abelianisation is free abelian and
[isomorphic to first homology](degree-one-hurewicz.md). A basis is therefore
nonempty. A basis vector cannot be divisible by $p$, as its own coordinate
is $1$. Thus reduction modulo $p$ gives a nonzero group, which forces
nonvanishing by the [coefficient formula](homology-modulo-integer-two-degrees.md). $\blacksquare$
