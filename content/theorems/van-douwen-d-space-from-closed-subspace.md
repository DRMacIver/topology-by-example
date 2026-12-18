---
name: 'Extending the D-space property across isolated points'
kind: general
concerns: {properties: [van-douwen-d-space]}
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_closed_subspace
---
## Statement

Let $A$ be a closed subspace of $X$ containing every nonisolated
point. If $A$ is a [D-space](../properties/van-douwen-d-space.md)
in the sense of van Douwen, so is $X$.

## Proof

Restrict a neighbourhood assignment $N$ to $A$ by intersecting the
assigned open sets with $A$. Choose a closed discrete $D\subseteq A$
whose assigned sets cover $A$. Then $D$ is closed in $X$ and
$E=X\setminus\bigcup_{d\in D} N(d)$ is a closed set of isolated points.
Hence $D\cup E$ is closed discrete, and its assigned sets cover $X$. $\blacksquare$
