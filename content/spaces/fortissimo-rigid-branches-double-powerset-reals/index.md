---
name: 'Fortissimo space over $\mathcal{P}(\mathcal{P}(\mathbb{R}))$ with rigid tree branches'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TallFortRigid.FortSuper
  module: TopologyByExample.Spaces.TallFortRigid
forms:
  subject: 'the Fortissimo space over $\mathcal{P}(\mathcal{P}(\mathbb{R}))$ with rigid tree branches'
---
## Definition

Let $I$ be $\mathcal{P}(\mathcal{P}(\mathbb{R}))$ with the ideal of countable subsets, and let $H$ be the countable [rigid tree layer](../rigid-tree-layer/index.md).
On the set $\{p\} \cup (I \times H)$, declare a subset $U$ open if $U \cap (\{x\} \times H)$
is open in $\{x\} \times H$ for every $x \in I$, and whenever $p \in U$ the set of indices
$x \in I$ for which $\{x\} \times H \not\subseteq U$ belongs to the ideal on $I$.
