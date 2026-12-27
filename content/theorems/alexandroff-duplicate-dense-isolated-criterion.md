---
name: "Finite open sets and isolated points in a duplicate"
kind: general
concerns: {properties: [dense-isolated-points, finite]}
status: lean
lean: TopologyByExample.AlexandroffDuplicate.denseIsolated_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md)
of $X$ has [dense isolated points](../properties/dense-isolated-points.md)
if and only if every finite nonempty open set in $X$ contains
an isolated point of $X$.

## Proof

For a finite open set $U$, the inner copy $i[U]$ is open since
we can delete all its outer points from $p^{-1}(U)$. In
particular an isolated point of $X$ gives an isolated inner
point. Conversely the trace of an isolated inner singleton on
the inner copy is open in $X$. Applying density to $i[U]$
therefore gives necessity.

Suppose the condition holds. A nonempty open set in the
duplicate either contains an outer point, which is isolated,
or contains a basic neighbourhood $B(U,F)$ with no outer points.
In this case $U\subseteq F$, so $U$ is finite and contains an
isolated point. Its inner copy lies in the given open set. $\blacksquare$
