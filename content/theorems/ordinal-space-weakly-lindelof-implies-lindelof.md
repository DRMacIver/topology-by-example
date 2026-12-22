---
name: 'Weakly Lindelöf ordinal spaces are Lindelöf'
kind: implication
hypotheses: [ordinal-space, weakly-lindelof]
conclusion: lindelof
status: lean
lean: TopologyByExample.OrdinalTopologySpace.lindelof_of_weaklyLindelof
---
## Statement

A [weakly Lindelöf](../properties/weakly-lindelof.md) [ordinal space](../properties/ordinal-space.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Let $X$ be the space, with a well order that gives its topology. For $x \in X$ the initial segment
$[0, x] = \{y : y \le x\}$ is open, since it is $X$ or the set of points below the successor of $x$, and it
is compact, since [well orders are conditionally complete](well-order-conditionally-complete.md) and
[closed intervals of a conditionally complete linear order are compact](conditionally-complete-order-compact-intervals.md).

Suppose that $X$ is not Lindelöf. If a countable set $S \subseteq X$ had no
upper bound, then $X$ would be the union of the compact sets $[0, s]$, $s \in S$, and so Lindelöf. Hence every
countable subset of $X$ is bounded. Also, $X$ has no greatest element, since otherwise it would be compact. So the
open sets $\{y : y < x\}$, $x \in X$, cover $X$. Let $S \subseteq X$ be countable, with upper bound $b$. The
union of the sets $\{y : y < s\}$, $s \in S$, is contained in the closed set $[0, b]$, which is not $X$, so
the union is not dense. Hence $X$ is not weakly Lindelöf. $\blacksquare$
