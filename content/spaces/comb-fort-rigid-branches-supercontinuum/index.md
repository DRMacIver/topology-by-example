---
name: 'Third comb Fort space with rigid tree branches'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TallFortRigid.CombSuper
  module: TopologyByExample.Spaces.TallFortRigid
forms:
  subject: 'the third comb Fort space with rigid tree branches'
---
## Definition

Let $I$ be the ground set $X_3 = \{0, 1\}^{X_2}$ of cardinality $2^{2^{\mathfrak{c}}}$ equipped with the third iterated tall family $\mathcal{H}_3$, and let $H$ be the countable [rigid tree layer](../rigid-tree-layer/index.md).
On the set $\{p\} \cup (I \times H)$, declare a subset $U$ open if $U \cap (\{x\} \times H)$
is open in $\{x\} \times H$ for every $x \in I$, and whenever $p \in U$ the set of indices
$x \in I$ for which $\{x\} \times H \not\subseteq U$ belongs to the ideal on $I$.
