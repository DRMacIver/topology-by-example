---
name: 'Fixed points of homeomorphisms of non-T₁ door spaces'
kind: implication
hypotheses: [door, ~t1]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.DoorSpace.fixed_point
---
## Statement

A [door space](../properties/door.md) failing [$T_1$](../properties/t1.md)
has the [homeomorphism fixed point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

If there is exactly one nonisolated point, every homeomorphism fixes it.
Otherwise there are at least two nonisolated points, since the space
cannot be discrete. In the [principal description](door-principal-presentation.md),
every set containing a distinguished point $p$ is open. For $q\ne p$ the
complement of $\{q\}$ is therefore open. Since $T_1$ fails, $\{p\}$ must be
the unique nonclosed singleton, and every homeomorphism fixes $p$.
$\blacksquare$
