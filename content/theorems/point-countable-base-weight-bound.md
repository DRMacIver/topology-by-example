---
name: 'Weight and density for a point-countable base'
kind: general
concerns:
  properties: [point-countable-base, separable, second-countable]
status: lean
lean: TopologyByExample.Cardinals.weight_le_density_of_pointCountableBase
---
## Statement

In a space with a [point-countable base](../properties/point-countable-base.md)
the weight is at most the density, taking both cardinals to be at least
$\aleph_0$.

## Proof

Let $D$ be a dense set of cardinality at most the density.
Each nonempty basic open set contains some $x\in D$. For each such
$x$ there are only countably many possibilities, so after deleting the
empty set the base has size at most $\max\{\aleph_0,|D|\}$. $\blacksquare$
