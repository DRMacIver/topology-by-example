---
name: Sequentially discrete
aliases: []
cross_ids:
  pi-base: P000167
lean: TopologyByExample.SequentiallyDiscreteSpace X
lean_invariant: TopologyByExample.Homeomorph.sequentiallyDiscreteSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class, so the two agree by unfolding.
  lean: [TopologyByExample.sequentiallyDiscreteSpace_iff]
forms:
  adjective: sequentially discrete
  predicate: is sequentially discrete
  negation: is not sequentially discrete
  plural: are sequentially discrete
  plural_negation: are not sequentially discrete
---
## Definition

A space $X$ is **sequentially discrete** if every convergent sequence is
eventually equal to its limit: whenever a sequence $(x_n)$ converges to a point
$x$, there is an $N$ with $x_n = x$ for all $n \ge N$.

## Motivation

In a sequentially discrete space the only convergent sequences are the eventually constant ones, so sequences do not distinguish the space from a discrete one. This holds in every [T₁ $P$-space](../theorems/p-space-sequentially-discrete.md), but also in some compact spaces, such as the [Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md). A [sequential](../theorems/sequential-sequentially-discrete-implies-discrete.md) space with the property is discrete. Every sequentially discrete space is [totally path disconnected](../theorems/sequentially-discrete-implies-totally-path-disconnected.md).
