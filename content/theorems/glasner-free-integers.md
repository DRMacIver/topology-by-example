---
name: 'A metrizable group topology on the integers with a free compact action and no nontrivial continuous characters'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.free_integers
concerns:
  properties: [compact, metrizable, admits-topological-group-structure]
  spaces: [circle]
references:
  - {source: pearl-2007-open-problems-ii, locator: 'Chapter 44, Question 1 and the integer formulation, pp. 439–440', note: 'The motivating question'}
---
## Statement

There is a [metrizable](../properties/metrizable.md) group topology
on $\mathbb Z$ in which every continuous homomorphism to the
[circle](../spaces/circle/index.md) is trivial, and a continuous
free action on a nonempty [compact](../properties/compact.md)
metrizable space with all orbits dense.

## Proof

Take the [Polish group and action](glasner-free-polish.md) obtained
from the minimal shift. Its topological generator $t$ has infinite
order, since every positive power generates densely and the group
is Hausdorff and nontrivial. Give $\mathbb Z$ the topology induced
by $n\mapsto t^n$. The simultaneous limits for $t$ give
[triviality of characters](simultaneous-rotation-integers.md).
The restricted action $(n,x)\mapsto t^n x$ is continuous and
free, and these very orbits are dense. $\blacksquare$
