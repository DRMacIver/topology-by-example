---
property: homogeneous
value: false
when: [reduced, different-blocks]
status: lean
lean: TopologyByExample.WordSum.not_homogeneousSpace
---
By the [description of the homeomorphisms](../results/homeomorphisms.md), a homeomorphism maps each
block to a block of the same kind, and maps each block that is not given by $Z$ to itself. If $A$,
$N$ and $B$ are not all empty, take a point $x$ in a block given by one of them, and a point $y$ in
a block given by $Z$. If $Z$ contains $\mathbb{Z}$ and another letter, take $x$ and $y$ in blocks
of these two kinds. In either case no homeomorphism takes $x$ to $y$. $\blacksquare$
