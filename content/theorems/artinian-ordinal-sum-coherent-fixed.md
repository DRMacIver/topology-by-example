---
name: A coherent ordinal sum with ultraconnected lower summand has fixed points
kind: general
concerns:
  properties: [artinian, t0, ultraconnected, coherent, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.ArtinianEnds.End.homeoFixed_of_coherent
---
## Statement

Let $Z$ and $T$ be nonempty [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) spaces, with $Z$
[ultraconnected](../properties/ultraconnected.md).
If their [ordinal sum](artinian-ordinal-sum-actions.md) $Z+T$
is [coherent](../properties/coherent.md), it has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

If $Z$ is compact then it [has a closed point](compact-t0-nonempty-implies-has-closed-point.md), which is
[fixed by every homeomorphism of $Z$](ultraconnected-closed-point-implies-homeomorphism-fixed-point.md).
Otherwise the [coherence criterion](ordinal-sum-coherence.md) requires every pair of
points of $T$ to have a common generalisation in $T$. To see this,
take any two points of $T$ and their least open
neighbourhoods in the sum. These exist by the
[Alexandrov property](artinian-implies-alexandrov.md) and are
compact, since one open set containing the given point covers its
least neighbourhood. Their intersection contains $Z$ and is compact
by coherence, so it also meets $T$.

Thus any two nonempty open subsets of $T$ meet. The
[well-quasi-order property](artinian-well-quasi-order.md) supplies a
minimal point, isolated since $T$ is Alexandrov and T₀. This is the
only isolated point, so every homeomorphism of $T$ fixes it.
In either case the [fixed-point property of one summand](artinian-ordinal-sum-action-properties.md)
suffices for homeomorphisms of the sum.
