---
name: Restrictions on the homeomorphism group force finitely many clopen singletons when components are open
kind: general
concerns:
  properties: [open-components, has-isolated-point, countable-homeomorphism-group, torsion-homeomorphism-group, abelian-homeomorphism-group]
status: lean
lean: TopologyByExample.DispersionIsolated.finite_clopen_points
---
## Statement

Suppose $X$ has [open components](../properties/open-components.md).
If its homeomorphism group is
[countable](../properties/countable-homeomorphism-group.md),
[torsion](../properties/torsion-homeomorphism-group.md) or
[abelian](../properties/abelian-homeomorphism-group.md), then $X$ has
only finitely many clopen singletons.

## Proof

Let $C$ be the union of the clopen singletons. Each such singleton is a
component, since [any connected subset meeting it lies in it](preconnected-subset-clopen.md).
Thus $C$ and its complement are unions of open components. In particular,
$C$ is a clopen discrete subspace.

Every permutation of $C$ extends by the identity on $X\setminus C$ to
a homeomorphism of $X$. Thus the homeomorphism group of $C$ inherits
the given restriction. A discrete space with a
[countable](discrete-countable-homeo-implies-finite.md),
[torsion](discrete-torsion-homeo-implies-finite.md) or
[abelian](discrete-abelian-homeo-implies-finite.md) homeomorphism
group is finite. $\blacksquare$
