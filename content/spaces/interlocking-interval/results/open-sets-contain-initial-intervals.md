---
name: Every nonempty open set contains an interval $(0, \tfrac1m)$
status: lean
lean: TopologyByExample.InterlockingInterval.exists_Ioo_subset
order: 1
---
## Statement

If $U \subseteq X$ is open and $x \in U$, there is an integer $m \ge 1$ such that
$U$ contains every point $y \in X$ with $y < \tfrac1m$.

## Proof

Say that a set $A \subseteq X$ is *good* if it is empty or contains all points of
$X$ below $\tfrac1m$ for some integer $m \ge 1$; we show that open sets are good. The
whole space is good (take $m = 1$), and each $S_n$ is good (take $m = n$). If $A$
contains the points below $\tfrac1m$ and $B$ those below $\tfrac1{m'}$, then
$A \cap B$ contains the points below $\tfrac1{m + m'}$, so the intersection of two
good sets is good. A union of good sets is good, since a nonempty union has a
nonempty member. Every open set is obtained from $X$ and the sets $S_n$ by finite
intersections and arbitrary unions, so it is good. $\blacksquare$
