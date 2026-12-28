---
name: 'Sets with the Baire property'
order: 12
status: lean
lean: TopologyByExample.JonesGraph.Example.meagre_of_baire_property
references:
  - source: baron-2017-big-graphs
    locator: 'item 5(ii), pp. 60–61'
---
## Statement

If $S$ has the Baire property in the plane and lies in $X$ or its
complement, then $S$ is meagre in the plane.

## Proof

Choose an open set $U$ such that the symmetric difference of $S$
and $U$ is meagre. Cover that difference by a meagre $F_\sigma$ set
$M$. Then $U\setminus M=S\setminus M$ is Borel, hence analytic.
By the [projection bound](small-projection.md) it is contained in a
countable union of vertical lines, each nowhere dense. The rest of
$S$ lies in $M$. $\blacksquare$
