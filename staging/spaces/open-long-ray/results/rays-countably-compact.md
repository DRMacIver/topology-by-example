---
name: Rays to the right are countably compact
status: lean
lean: TopologyByExample.OpenLongRay.isCountablyCompact_Ici
order: 2
---
## Statement

For every $a \in M$, the ray $\{x \in M : x \ge a\}$ is countably compact: every sequence in it has a
cluster point in it.

## Proof

Let $(x_n)$ be a sequence with $x_n \ge a$. The set of its terms is countable, so it
[has an upper bound $b$ in $M$](countable-sets-bounded.md), and every $x_n$ lies in $[a, b]$. This
closed interval of the long ray is [homeomorphic to $[0, 1]$](../../long-ray/results/closed-intervals-arcs.md),
hence compact, and it lies in $M$; so the sequence has a cluster point in $[a, b]$, which lies in the
ray. $\blacksquare$
