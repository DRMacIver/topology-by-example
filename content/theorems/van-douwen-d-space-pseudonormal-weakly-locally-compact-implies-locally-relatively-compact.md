---
name: Pseudonormal weakly locally compact D-spaces are locally relatively compact
kind: implication
hypotheses: [van-douwen-d-space, pseudonormal, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalSeparation.compact_dSpace
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[weakly locally compact](../properties/weakly-locally-compact.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Fix $x$. The [closed subspace](closed-subspace-van-douwen-d-space.md)
$\overline{\{x\}}$ is a nonempty D-space, so it
[has a closed point](nonempty-van-douwen-d-space-implies-has-closed-point.md)
$y$, closed also in the whole space.

Choose a compact neighbourhood $K$ of $y$. The closed sets $\{y\}$ and
$X\setminus\operatorname{int}K$ have disjoint open neighbourhoods by
pseudonormality. The first neighbourhood $U$ therefore satisfies
$\overline U\subseteq\operatorname{int}K$. Since $y\in U$, also $x\in U$.
Finally $\overline U$ is a closed subset of the compact set $K$ and hence
compact. $\blacksquare$
