---
name: Limit points in pseudonormal star-compact spaces
kind: implication
hypotheses: [pseudonormal, star-compact]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.StarCover.StarCompact.limitPointCompact_of_pseudonormal
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[star-compact](../properties/star-compact.md) space is
[limit point compact](../properties/limit-point-compact.md).

## Proof

Suppose an infinite set has no limit point. Choose a countably
infinite subset $D=\{x_n:n\in\mathbb N\}$ with distinct $x_n$.
Every subset of $D$ is closed, since a point in its closure but
outside it would be a limit point of the original set.

For each $n$ separate $\{x_n\}$ and $D\setminus\{x_n\}$ by disjoint
open sets $V_n$ and $W_n$, respectively. Put
$A_n=V_n\cap\bigcap_{i<n}W_i$. These are pairwise disjoint open
neighbourhoods of the $x_n$. Use pseudonormality again to separate
$D$ from the complement of $\bigcup_n A_n$ by disjoint open sets
$G$ and $H$, respectively.

Now $(G\cap A_n)_{n\in\mathbb N}$ is locally finite. At a point
of $A_m$ only the $m$th set can meet $A_m$, and elsewhere $H$
misses the whole family. Each member contains the closed singleton
$\{x_n\}$, contradicting the
[finite bound from star-compactness](star-selections-open-point-closures.md).
$\blacksquare$
