---
name: Disjoint sums distinguished by strong local homogeneity
kind: transfer
operator: sum
clauses:
  - [~arg1.strongly-locally-homogeneous, ~arg2.homogeneous, arg2.strongly-locally-homogeneous, ~arg1.compact-open-homeo-group, ~arg2.compact-open-homeo-group, result.compact-open-homeo-group]
  - [~arg1.strongly-locally-homogeneous, ~arg2.homogeneous, arg2.strongly-locally-homogeneous, ~arg1.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.strongly-locally-homogeneous, ~arg2.homogeneous, arg2.strongly-locally-homogeneous, ~arg2.homeomorphism-fixed-point-property, result.homeomorphism-fixed-point-property]
  - [~arg1.strongly-locally-homogeneous, ~arg2.homogeneous, arg2.strongly-locally-homogeneous, ~result.finitely-many-orbits, arg1.finitely-many-orbits]
  - [~arg1.strongly-locally-homogeneous, ~arg2.homogeneous, arg2.strongly-locally-homogeneous, ~result.finitely-many-orbits, arg2.finitely-many-orbits]
  - [~arg1.strongly-locally-homogeneous, ~arg2.homogeneous, arg2.strongly-locally-homogeneous, ~result.open-orbits, arg1.open-orbits]
  - [~arg1.strongly-locally-homogeneous, ~arg2.homogeneous, arg2.strongly-locally-homogeneous, ~result.open-orbits, arg2.open-orbits]
  - [~arg1.strongly-locally-homogeneous, ~arg2.homogeneous, arg2.strongly-locally-homogeneous, ~arg1.separable, ~arg2.separable, ~result.countable-dense-homogeneous, arg1.countable-dense-homogeneous]
  - [~arg1.strongly-locally-homogeneous, ~arg2.homogeneous, arg2.strongly-locally-homogeneous, ~arg1.separable, ~arg2.separable, ~result.countable-dense-homogeneous, arg2.countable-dense-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.LocalMotionSums.laws
lean_proof: "TopologyByExample.HomeoGroups.LocalMotionSums.laws (X := X) (Y := Y)"
---
## Statement

Suppose $X$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
and $Y$ is [homogeneous](../properties/homogeneous.md) but fails strong local
homogeneity. If both homeomorphism groups are
[topological groups in the compact-open topology](../properties/compact-open-homeo-group.md),
so is the homeomorphism group of $X\sqcup Y$. If either summand has the
[homeomorphism fixed point property](../properties/homeomorphism-fixed-point-property.md),
so does the sum.

If the sum has [finitely many orbits](../properties/finitely-many-orbits.md)
or [open orbits](../properties/open-orbits.md), each summand has the corresponding
property. If both summands are [separable](../properties/separable.md),
[countable dense homogeneity](../properties/countable-dense-homogeneous.md)
also passes from the sum to both summands.

The same holds with the two summands exchanged.

## Proof

Suppose a homeomorphism of the sum carries a point of $X$ into $Y$.
By homogeneity of $Y$, postcomposing with homeomorphisms supported on $Y$
can move that point to any point of $Y$. Thus the images of the open
summand $X$ under homeomorphisms cover the sum. The basic neighbourhoods
and motions witnessing strong local homogeneity on $X$ transfer to these
copies by conjugation, with the motions extended by the identity on the
complement. This makes the whole sum strongly locally homogeneous and
[hence so is $Y$](sum-strongly-locally-homogeneous.md), a contradiction.

Consequently both summands are invariant. The
[direct product argument](sum-weakly-locally-compact-nowhere-locally-compact.md)
for invariant summands now applies.

Exchanging the two summands changes the sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
