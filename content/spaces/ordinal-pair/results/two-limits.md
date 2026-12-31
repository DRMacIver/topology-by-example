---
name: At most two limits
status: lean
lean: TopologyByExample.OrdinalPair.at_most_two
---
## Statement

No infinite set converges to three distinct points.

## Proof

The [endpoint cannot be a limit](../sequential.md) of an infinite
converging set. For three different countable ordinals $a_i$, choose
pairwise disjoint order neighbourhoods $U_i$ of the $a_i$ and
pairwise disjoint Cantor neighbourhoods $V_i$ of their labels.
An ordinal can lie in at most one $U_i$ and at most one
$j^{-1}[V_i]$. But an infinite set converging to all three points
would be [almost contained](patches.md) in each of the three
unions $U_i\cup j^{-1}[V_i]$. This is impossible. $\blacksquare$

In particular a sequence has at most two limits. Its range converges
as a set to every limit of the sequence. If the range is finite,
the sequence must eventually equal each limit by [$T_1$](../t1.md).
