---
name: 'Powers of leading-index groups have the fan tightness of the label powers'
kind: general
concerns:
  properties: [countable, t1, almost-discrete, countable-fan-tightness, countable-strong-fan-tightness]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Leading.power_fan_iff
---
## Statement

Let $G$ be a [leading-index group](../families/leading-index-groups/index.md)
with [$T_1$](../properties/t1.md) label space $X$. Suppose all
points of $X$ except possibly the root are isolated.
For any index set $I$, the power $G^I$ has
[countable fan tightness](../properties/countable-fan-tightness.md)
if and only if $X^I$ does. The same holds for
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

The label space [embeds in the group](leading-index-dense-sections.md),
so its power embeds in the group power. Both properties
[pass to subspaces](fan-tightness-hereditary.md).

For the converse take sets $A_n\subseteq G^I$ and a point $a$ in
the closure of every $A_n$. Choose a
[continuous map $F_a:G^I\to X^I$](leading-index-power-coordinates.md)
whose inverse images of neighbourhoods of $F_a(a)$ form a local
base at $a$. By continuity $F_a(a)$ is in the closure of every
$F_a[A_n]$.

Select finite sets $B_n\subseteq F_a[A_n]$ whose union has $F_a(a)$
in its closure, selecting one point per row in the strong case.
For each $b\in B_n$ choose one preimage in $A_n$. Every neighbourhood
of $a$ contains the inverse image of a neighbourhood of $F_a(a)$,
so meets the union of the selections.
$\blacksquare$
