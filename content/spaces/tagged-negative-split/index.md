---
name: Tagged splitting compactum with negative tests under a Scott chain
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TaggedNegative.Space
  module: TopologyByExample.Spaces.NegativeSplit.Examples
forms:
  subject: the tagged splitting compactum with negative tests under a Scott chain
---
## Definition

Let $K$ be the [splitting compactum with negative coordinate tests](../negative-split/index.md).
Choose a well-order $\le$ of its underlying set of least possible order type.
For each $x\in K$ add two tags $a_x,b_x$, and for each $x\le y$
add a comparison point $c_{xy}$. In the resulting set $L$ declare
$U$ open if $U\cap K$ is open in $K$ and
$$
a_x\in U\ \Longrightarrow\ x\in U,\qquad
c_{xy}\in U\ \Longrightarrow\ a_x,b_y\in U.
$$
These conditions are preserved by unions and finite intersections.
They make $K$ an open subspace of $L$.

Above $L$ put the [Scott chain](../nat-top-scott/index.md)
$T=\mathbb N\cup\{\top\}$. In the disjoint union $X=L\cup T$
the open sets are $\varnothing$, the rays
$R_n=\{m\in\mathbb N:m\ge n\}\cup\{\top\}$, and the sets $V\cup T$
with $V$ open in $L$. These form a topology inducing the original
topologies on the closed subspace $L$ and the open subspace $T$.

## Description

The relation between the two families of tags recovers the chosen
well-order. It forces every homeomorphism to fix $L$ pointwise, and
the [compact-open topology makes the homeomorphism group a topological group](compact-open-homeo-group.md).
The space remains [countably tight](countable-tightness.md).
It is [compactly generated](k2-space.md) and
[fails to be pseudoradial](pseudoradial.md).
