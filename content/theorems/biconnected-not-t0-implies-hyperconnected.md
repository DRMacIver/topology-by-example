---
name: Biconnected spaces that are not T₀ are hyperconnected
kind: implication
hypotheses: [biconnected, ~t0]
conclusion: hyperconnected
status: lean
lean: TopologyByExample.BiconnectedNonT0.preirreducibleSpace
---
## Statement

Every [biconnected](../properties/biconnected.md) space that is
[not T₀](../properties/t0.md) is [hyperconnected](../properties/hyperconnected.md).

## Proof

Because $X$ is biconnected and not $T_0$, it
[has at most three points](biconnected-not-t0-three-point-bound.md) and contains two distinct topologically indistinguishable points $a$ and $b$.
Suppose for contradiction that $U$ and $V$ are disjoint nonempty open subsets
of $X$. Since $X$ is connected, $U \cup V \ne X$, so there exist points
$x \in U$, $y \in V$, and $d \in X \setminus (U \cup V)$. These three points
are pairwise distinct and pairwise topologically distinguishable via $U$ and
$V$, so at most one of $a$ and $b$ can belong to $\{x, y, d\}$. The remaining
point from $\{a, b\}$ gives a fourth distinct point of $X$, a contradiction.
Hence every two nonempty open sets meet, and $X$ is hyperconnected.
$\blacksquare$
