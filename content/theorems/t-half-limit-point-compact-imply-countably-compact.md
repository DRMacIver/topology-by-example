---
name: Countable compactness from limit point compactness under $T_{1/2}$
kind: implication
hypotheses: [t-half, limit-point-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.THalfSpace.countablyCompact
---
## Statement

A [limit point compact](../properties/limit-point-compact.md)
[$T_{1/2}$ space](../properties/t-half.md) is
[countably compact](../properties/countably-compact.md).

## Proof

Suppose a countable open cover $(U_n)_{n\in\mathbb N}$ has no
finite subcover. For each $n$ choose a point outside
$U_0\cup\cdots\cup U_n$. Its closure also misses this union and
[contains a closed point](t-half-closed-specialisations.md) $y_n$.

The set of the $y_n$ is infinite, since any finite set lies in
some initial union. Yet $U_k$ contains only finitely many of the
$y_n$. For any $x\in U_k$, removing these closed points other than
$x$ leaves a neighbourhood of $x$ meeting the set at most at $x$.
There is no limit point, a contradiction. $\blacksquare$
