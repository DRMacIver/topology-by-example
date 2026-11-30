---
name: Sequentially discrete
aliases: []
role: secondary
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
