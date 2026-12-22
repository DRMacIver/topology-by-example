---
name: Symmetries of sums distinguished by compact neighbourhoods
kind: transfer
operator: sum
clauses:
  - [~arg1.weakly-locally-compact, ~arg2.nowhere-locally-compact, ~arg1.finite-homeomorphism-group, ~arg2.finite-homeomorphism-group, result.finite-homeomorphism-group]
  - [~arg1.weakly-locally-compact, ~arg2.nowhere-locally-compact, ~arg1.countable-homeomorphism-group, ~arg2.countable-homeomorphism-group, result.countable-homeomorphism-group]
  - [~arg1.weakly-locally-compact, ~arg2.nowhere-locally-compact, ~arg1.abelian-homeomorphism-group, ~arg2.abelian-homeomorphism-group, result.abelian-homeomorphism-group]
  - [~arg1.weakly-locally-compact, ~arg2.nowhere-locally-compact, ~arg1.torsion-homeomorphism-group, ~arg2.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
  - [~arg1.weakly-locally-compact, ~arg2.nowhere-locally-compact, ~arg1.compact-open-homeo-group, ~arg2.compact-open-homeo-group, result.compact-open-homeo-group]
  - [~arg1.weakly-locally-compact, ~arg2.nowhere-locally-compact, ~arg1.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.weakly-locally-compact, ~arg2.nowhere-locally-compact, ~arg2.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.weakly-locally-compact, ~arg2.nowhere-locally-compact, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~arg1.weakly-locally-compact, ~arg2.nowhere-locally-compact, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
  - [~arg1.weakly-locally-compact, ~arg2.nowhere-locally-compact, ~result.open-orbits, arg1.open-orbits]
  - [~arg1.weakly-locally-compact, ~arg2.nowhere-locally-compact, ~result.open-orbits, arg2.open-orbits]
  - [~arg1.weakly-locally-compact, ~arg2.nowhere-locally-compact, ~arg1.separable, ~arg2.separable, ~result.countable-dense-homogeneous, arg1.countable-dense-homogeneous]
  - [~arg1.weakly-locally-compact, ~arg2.nowhere-locally-compact, ~arg1.separable, ~arg2.separable, ~result.countable-dense-homogeneous, arg2.countable-dense-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.CompactNeighbourhoodSums.laws
lean_proof: "TopologyByExample.HomeoGroups.CompactNeighbourhoodSums.laws (X := X) (Y := Y)"
---
## Statement

Let $X$ be [weakly locally compact](../properties/weakly-locally-compact.md)
and $Y$ [nowhere locally compact](../properties/nowhere-locally-compact.md).
If both homeomorphism groups are finite, countable, abelian or torsion, the
homeomorphism group of the sum $X\sqcup Y$ has the same property. If both are
[topological groups in the compact-open topology](../properties/compact-open-homeo-group.md),
then so is the group of the sum.

If either summand has the [homeomorphism fixed point property](../properties/homeomorphism-fixed-point-property.md),
so does the sum. If the sum has [finitely many orbits](../properties/finitely-many-orbits.md)
or [open orbits](../properties/open-orbits.md), each summand has the corresponding
property. If both summands are [separable](../properties/separable.md), then
[countable dense homogeneity](../properties/countable-dense-homogeneous.md)
also passes from the sum to both summands.

The same holds with the two summands exchanged.

## Proof

A point in the sum has a compact neighbourhood precisely when it belongs
to $X$. Indeed, a compact neighbourhood in either summand remains one in
the sum, and its converse follows by intersecting with the closed summand.
Every homeomorphism therefore preserves both summands.

Restriction identifies the homeomorphism group with the direct product
of the two groups, giving the algebraic assertions. It also identifies
the compact-open topologies. A test on a compact set splits into tests on
its compact intersections with the summands, and a test in either summand
is already a test in the sum. This proves the topological group assertion.

Fixed points and orbits can now be read off within each summand.
To match two countable dense subsets of one summand, adjoin the same
countable dense subset of the other to both, match them in the sum and
restrict.

Exchanging the two summands changes the sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
