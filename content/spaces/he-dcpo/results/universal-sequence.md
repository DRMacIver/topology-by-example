---
name: An unbounded sequence of maximal points converging to every point
status: lean
lean: TopologyByExample.HeDcpo.universal_maximal
---
## Statement

In [He's locally compact dcpo](../index.md) there are pairwise
incomparable maximal points $p_n$ of height $n$ such that the sequence
$(p_n)$ converges to every point and has no upper bound.

## Proof

A sequence converges to every point exactly when its heights tend
to infinity. Indeed, the [height rays](../countable-pi-weight.md)
$U_n=\{x:h(x)>n\}$ are nonempty open sets and every nonempty open
set contains one of them. Thus having a tail in every nonempty open
set is equivalent to having a tail in each $U_n$.

Choose a [maximal point](../hyperconnected.md) at each natural
height. The points are distinct and therefore incomparable.
Their heights tend to infinity, so the sequence has every point as
a limit. Since height is monotone, each point bounds only finitely
many terms. $\blacksquare$
