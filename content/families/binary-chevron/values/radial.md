---
property: radial
value: true
when: [chevron]
status: lean
lean: TopologyByExample.BinaryChevron.radial
references:
  - source: nyikos-1997-tree-topologies
    locator: '§2, Example 3'
    note: 'radiality of the chevron topology'
---
Let $x\in\overline A$. If $D_x$ is empty, then $x$ is
[isolated](../results/isolated.md), so $x\in A$ and a constant net suffices.
Otherwise use the well-order on $D_x$ to index a
[transfinite sequence](../../../properties/radial.md). For each $i\in D_x$
choose $a_i\in A\cap N(x,\{i\})$. Every $a_i$ lies in $E(x)$.
For any finite $F\subseteq D_x$, once $i$ is at least every element of
$F$, the prefix through $i$ ensures $a_i\in N(x,F)$. Thus $a_i\to x$.
$\blacksquare$
