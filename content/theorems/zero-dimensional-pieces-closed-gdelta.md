---
name: Matching zero-dimensional pieces across a closed Gδ
kind: general
concerns: {properties: [regular, t1, locally-second-countable, zero-dimensional, countable-dimensional]}
status: lean
lean: TopologyByExample.ChartDimension.Pieces.join
---
## Statement

Let $X$ be [locally second countable](../properties/locally-second-countable.md),
[regular](../properties/regular.md) and [$T_1$](../properties/t1.md).
If $L$ is a closed $G_\delta$ in $X$ and each of $L$ and $X\setminus L$
is a union of $n$ [zero-dimensional](../properties/zero-dimensional.md)
subspaces, then so is $X$.

## Proof

Write $L=\bigcup_{i<n}A_i$ and $X\setminus L=\bigcup_{i<n}B_i$
for the given covers. For each $i$ consider $S_i=A_i\cup B_i$.
The set $A_i$ is closed in $S_i$. Write $X\setminus L$ as a
countable union of closed sets in $X$. Their intersections with
$S_i$ are closed in $S_i$ and zero-dimensional as subspaces of $B_i$.
Hence $S_i$ is a [countable closed union of zero-dimensional
subspaces](locally-second-countable-zero-dimensional-closed-sum.md)
and is itself zero-dimensional. $\blacksquare$
