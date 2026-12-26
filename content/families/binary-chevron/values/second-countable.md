---
property: second-countable
value: true
when: [countable, short]
status: lean
lean: TopologyByExample.BinaryChevron.secondCountable
---
Record each node as a point of $\{0,1,*\}^I$, with $*$ for a blank
and all three symbols discrete. Each coordinate is continuous. A bit
can be fixed by testing that coordinate. A blank there forces the domain
to be finite, so every node with this blank is
[isolated](../results/isolated.md).

The resulting map is injective and carries a [compact](compact.md)
space continuously into a Hausdorff space. It is therefore an embedding.
The countable product has a countable base of finite coordinate
specifications, which restricts to a countable base on the tree.
$\blacksquare$
