---
name: Locally path connected spaces are locally connected
kind: implication
hypotheses: [locally-path-connected]
conclusion: locally-connected
cross_ids:
  pi-base: [T000064]
status: lean
lean: instance
---
## Statement

Every [locally path connected](../properties/locally-path-connected.md) space is
[locally connected](../properties/locally-connected.md).

## Proof

Let $X$ be locally path connected, $x \in X$ and $N$ a neighbourhood of $x$. Every
point has a neighbourhood base of open path connected sets (an equivalent form of
[local path connectedness](../properties/locally-path-connected.md)), so there is
an open path connected set $U$ with $x \in U \subseteq N$. With its subspace
topology $U$ is a path connected space, since a path in $X$ with values in $U$ is
continuous as a map into $U$. So $U$ is connected, by the theorem that
[path connected spaces are connected](path-connected-implies-connected.md).
$\blacksquare$
