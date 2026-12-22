---
name: Compact intersections in spaces of countable spread
kind: general
concerns:
  properties: [countable-spread, countable-tightness]
status: lean
lean: TopologyByExample.CompactRadialLayers.stable_omega
---
## Statement

Suppose $X$ has [countable spread](../properties/countable-spread.md)
and $A\subseteq X$ contains the closure of each countable subset of $A$.
Then $A$ has the following properties.

1. $A$ is sequentially closed.
2. $A\cap C$ is compact for every compact subset $C$ of $X$.
3. Every sequence in $A$ has a subsequence all of whose cluster points in $X$ lie in $A$.

## Proof

All cluster points and limits of a sequence lie in the closure of its
countable range. In particular, for compact $C$ every sequence in
$B=A\cap C$ has a cluster point in $B$, so $B$ is countably compact.

To see that $B$ is Lindelöf, take a cover by open sets of $X$. As long
as possible choose a point of $B$ outside both the closure of the
earlier points and the union of the earlier chosen open sets, then
choose a cover member containing it. Each point has a neighbourhood
missing all other chosen points, by intersecting its cover member
with the complement of the closure of its predecessors. Countable
spread forces the process to stop before $\omega_1$.

The closure in $C$ of the chosen points is compact and contained in
$B$. A finite subcover of this closure together with the chosen
members covers $B$. Thus $B$ is Lindelöf and hence compact. $\blacksquare$
