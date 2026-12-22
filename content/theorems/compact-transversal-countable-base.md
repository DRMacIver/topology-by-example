---
name: 'A countable set meeting all nondegenerate subcontinua gives a countable base'
kind: general
status: lean
lean: TopologyByExample.Crossing.HasCountableTransversal.secondCountable
concerns:
  properties: [compact, t2, locally-connected, perfectly-normal, second-countable]
---
## Statement

Let $X$ be a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md),
[locally connected](../properties/locally-connected.md),
[perfectly normal](../properties/perfectly-normal.md) space.
If a closed subset $F\subseteq X$ contains a countable set $D$
meeting every nondegenerate subcontinuum of $F$, then $F$ is
[second countable](../properties/second-countable.md). A nondegenerate subcontinuum is a compact connected
set with at least two points.

## Proof

Take a [monotone projection](perfect-compact-monotone-projection.md)
saturating $X\setminus F$ and all the sets $X\setminus\{d\}$ for
$d\in D$. Each fibre meeting $F$ lies in $F$. It is compact and
connected. If it contained two points it would contain some $d\in D$,
whose fibre is a singleton by construction. Thus the projection is
injective on $F$. It embeds $F$ in a countable product of real lines
by compactness. $\blacksquare$
