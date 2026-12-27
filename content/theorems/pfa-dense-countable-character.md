---
name: 'Dense countable character under PFA'
kind: general
status: lean
axioms: [pfa]
lean: TopologyByExample.CompactHausdorff.dense_countable_character_of_pfa
concerns:
  properties: [compact, t2, countable-tightness, first-countable]
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). In a
[compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space of [countable tightness](../properties/countable-tightness.md),
the points with a countable neighbourhood base form a dense set.

## Proof

Let $O$ be nonempty and open. Separate a point of $O$ from the
complement of $O$ by a continuous real function. Its zero set $H$ can
be taken to contain the point and lie in $O$. This is a compact
Hausdorff space of countable tightness, so it has a
[point of countable character](pfa-compact-countable-character.md).
Since $H$ is a $G_\delta$, a countable local base
[lifts to the ambient space](countable-character-gdelta-subspace.md). $\blacksquare$
