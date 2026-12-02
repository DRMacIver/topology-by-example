---
name: Connected subsets contain their endpoint arcs
kind: general
status: lean
lean: TopologyByExample.NoSimpleClosedCurve.arc_subset_of_isPreconnected
references:
- source: nadler-continuum-theory
  locator: 10.6–10.10, pp. 168–170
---
## Statement

Let $X$ be a Hausdorff locally path-connected space containing no
[simple closed curve](no-circle-unique-arcs.md). If a connected subset
$S\subseteq X$ contains the endpoints of an arc, it contains the whole arc.

## Proof

Let $p$ be an arc from $a$ to $b$ with $a,b\in S$. Suppose that a point $z$
on the arc lies outside $S$. The connected set $S$ lies in one connected
component $K$ of $X\setminus\{z\}$. Local path connectedness makes $K$
open and path connected. Thus there is a path from $a$ to $b$ in $K$.
It contains an [arc with those endpoints](hausdorff-path-contains-arc.md).
[Uniqueness of arcs](no-circle-unique-arcs.md) makes its image equal to the
image of $p$, contradicting $z\notin K$. $\blacksquare$
