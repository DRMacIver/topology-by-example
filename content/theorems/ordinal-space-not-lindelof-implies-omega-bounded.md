---
name: 'Ordinal spaces that are not Lindelöf are ω-bounded'
kind: implication
hypotheses: [ordinal-space, ~lindelof]
conclusion: omega-bounded
status: lean
lean: TopologyByExample.OrdinalTopologySpace.omegaBounded_of_not_lindelof
---
## Statement

An [ordinal space](../properties/ordinal-space.md) that is not [Lindelöf](../properties/lindelof.md) is [ω-bounded](../properties/omega-bounded.md).

## Proof

Let $X$ be the space, with a well order that gives its topology. For $x \in X$ the initial segment
$[0, x] = \{y : y \le x\}$ is open, since it is $X$ or the set of points below the successor of $x$, and it
is compact, since [well orders are conditionally complete](well-order-conditionally-complete.md) and
[closed intervals of a conditionally complete linear order are compact](conditionally-complete-order-compact-intervals.md).

Suppose that $X$ is not Lindelöf. If a countable set $S \subseteq X$ had no
upper bound, then $X$ would be the union of the compact sets $[0, s]$, $s \in S$, and so Lindelöf. Hence every
countable subset of $X$ is bounded. If $b$ is an upper bound of a countable set $S$, then $\overline{S}$ is a
closed subset of the compact set $[0, b]$, so it is compact. $\blacksquare$
