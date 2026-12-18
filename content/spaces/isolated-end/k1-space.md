---
value: false
status: lean
lean: TopologyByExample.IsolatedEnd.not_k1
---
Let $K$ be compact. Remove the open set consisting of $p$ and all
positive isolated ordinals. What remains of $K$ is compact in
$\omega_1$, hence bounded by some $\alpha<\omega_1$. Thus
$K\cap(\alpha,\omega_1)$ consists of isolated ordinals. It is closed
in $\omega_1$ since $K$ is [closed](t2.md) and $[0,\alpha]$ is open.

This closed set must also be bounded. Otherwise it would contain a
strictly increasing sequence whose supremum is a countable limit
ordinal. Closedness would put that nonisolated point in the set.
Consequently all ordinals of $K$ are bounded, so $\{p\}\cap K$ is
open in $K$. But $\{p\}$ is not open since there are successor
ordinals above every bound. $\blacksquare$
