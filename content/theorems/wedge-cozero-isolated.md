---
name: A cozero complemented wedge with a hyperconnected summand
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.perfectly-normal, ~arg2.hyperconnected, ~arg2.nondegenerate, ~result.cozero-complemented, arg1.has-isolated-point]
exchange: true
status: lean
lean: TopologyByExample.ClosedPointWedge.isolated_of_cozero
lean_proof: "fun hX hY hN hH hD h ↦ by let := hX; let := hY; let := hN; let := hH; let := hD; exact TopologyByExample.ClosedPointWedge.isolated_of_cozero h"
---
## Statement

Suppose that $X$ and $Y$ have closed points, $X$ is
[perfectly normal](../properties/perfectly-normal.md) and $Y$ is
[hyperconnected](../properties/hyperconnected.md) with at least two points.
If the [closed-point wedge](../operators/wedge.md) $X\vee Y$ is
[cozero complemented](../properties/cozero-complemented.md), then $X$ has an isolated point.

The same holds with the two summands exchanged.

## Proof

Write $p$ for the identified point. In $X$ the singleton $\{p\}$ is a zero set.
Extend its defining function by zero on $Y$. The resulting cozero set is
$X\setminus\{p\}$. A disjoint cozero set $V$ with dense union must meet the
nonempty open set $Y\setminus\{p\}$. Every continuous real-valued function
on $Y$ is constant, since two distinct values would have disjoint open
neighbourhoods with nonempty preimages. Thus $V$ contains all of $Y$.
Its trace on $X$ is the open singleton $\{p\}$.

Exchanging the two summands changes the wedge sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
