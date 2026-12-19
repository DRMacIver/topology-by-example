---
name: Cofinite-point extensions of T₁ spaces with small homeomorphism groups
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.t1, ~arg1.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~arg1.t1, ~arg1.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~arg1.t1, ~arg1.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
  - [~arg1.t1, ~arg1.countable-homeomorphism-group, ~result.open-orbits, arg1.finite]
  - [~arg1.t1, ~arg1.torsion-homeomorphism-group, ~result.open-orbits, arg1.finite]
status: lean
lean: TopologyByExample.CofinitePoint.small_group
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.CofinitePoint.finite_group,
    fun _ ↦ TopologyByExample.CofinitePoint.countable_group,
    fun _ ↦ TopologyByExample.CofinitePoint.torsion_group,
    fun _ ↦ (TopologyByExample.CofinitePoint.small_group (X := X)).2.2.2.1,
    fun _ ↦ (TopologyByExample.CofinitePoint.small_group (X := X)).2.2.2.2⟩
---
## Statement

Let $X$ be [T₁](../properties/t1.md). If its homeomorphism group is
[finite](../properties/finite-homeomorphism-group.md),
[countable](../properties/countable-homeomorphism-group.md) or
[torsion](../properties/torsion-homeomorphism-group.md), the same holds
for the [cofinite-point extension](../operators/cofinite-point.md) $E(X)$.
In each case the orbit of the added point is finite, so if $X$ is
infinite this orbit is not open.

## Proof

Write $C$ for the set of points in $X$ whose open neighbourhoods
are all cofinite. Each permutation of $C$ extends by the identity
to a homeomorphism. Indeed, an open set disjoint from $C$ is fixed
and an open set meeting $C$ remains cofinite, hence open, under
any such permutation. Thus $C$ is finite under any of the given
hypotheses. Otherwise, on a countably infinite subset of $C$ we
could take independent transpositions of disjoint pairs to obtain
uncountably many permutations, or a shift to obtain a permutation
of infinite order.

Write $p$ for the added point. Its orbit lies in $C\cup\{p\}$, since
every open neighbourhood of $p$ is cofinite and $X$ is open in $E(X)$.
Consequently its stabiliser has finite index. This stabiliser is
isomorphic by restriction to the homeomorphism group of $X$, as
each homeomorphism extends by fixing $p$. Finiteness and countability
therefore pass to the extension. For the torsion assertion, each
homeomorphism of $E(X)$ has a positive power fixing $p$, so a further
positive power is the identity. Finally, if the orbit of $p$ is open
then it is cofinite as well as finite. $\blacksquare$
