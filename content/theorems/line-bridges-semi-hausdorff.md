---
name: 'Line bridges preserve semi-Hausdorff separation over Hausdorff spaces'
kind: general
concerns:
  properties: [semi-hausdorff, t2]
status: lean
lean: TopologyByExample.LineBridges.Rows.semi_hausdorff
---
## Statement

Any enlargement of a Hausdorff space by
[line bridges](line-bridges-constant.md) is
[semi-Hausdorff](../properties/semi-hausdorff.md).

## Proof

For $x\ne y$, seek a neighbourhood $U$ of $x$ and an open set
$V$ disjoint from $U$ with $y\in\overline V$. Then
$\operatorname{int}\overline U$ is a regular open neighbourhood
of $x$ disjoint from $\overline V$, as required.

Disjoint open neighbourhoods suffice whenever they exist.
The [inseparable pairs](line-bridges-hausdorff-subspaces.md)
in the whole space are exactly a bridge and one of its marks.

If $x$ is a mark and $y$ its bridge, take disjoint old open
neighbourhoods of the two marks for $U$ and $V$. Both have
the bridge in their closure.

If $x$ is the bridge and $y$ a mark, take disjoint old open
neighbourhoods of the marks. Shorten the two sides of the bridge
to lie in those neighbourhoods, giving $U$. At $y$ take a short
open interval on the side opposite the one used by $U$, still
inside the chosen old neighbourhood. This interval serves
as $V$. $\blacksquare$
