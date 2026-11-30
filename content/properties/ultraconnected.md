---
name: Ultraconnected
aliases: []
cross_ids:
  steen-seebach: ultraconnected
  pi-base: P000040
lean: TopologyByExample.UltraconnectedSpace X
lean_invariant: TopologyByExample.Homeomorph.ultraconnectedSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class, so the two agree by unfolding.
  lean: [TopologyByExample.ultraconnectedSpace_iff]
forms:
  adjective: ultraconnected
  predicate: is ultraconnected
  negation: is not ultraconnected
  plural: are ultraconnected
  plural_negation: are not ultraconnected
---
## Definition

A space $X$ is **ultraconnected** if for any two points $x, y \in X$ the
closures $\overline{\{x\}}$ and $\overline{\{y\}}$ meet. In particular the empty
space is ultraconnected.

Equivalently, any two nonempty closed subsets of $X$ meet. If $F$ and $G$ are
nonempty closed sets, choose $x \in F$ and $y \in G$; then
$\overline{\{x\}} \subseteq F$ and $\overline{\{y\}} \subseteq G$, so $F$ and
$G$ meet. Conversely, the closures of two points are nonempty closed sets.
