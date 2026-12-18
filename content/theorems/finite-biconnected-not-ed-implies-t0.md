---
name: Non-extremally-disconnected finite biconnected spaces are T₀
kind: implication
hypotheses: [finite, biconnected, ~extremally-disconnected]
conclusion: t0
status: lean
lean: TopologyByExample.FiniteT0.t0Space_of_finite_biconnected_not_ed
---
## Statement

Every [finite](../properties/finite.md) [biconnected](../properties/biconnected.md) space that is not [extremally disconnected](../properties/extremally-disconnected.md) is [T₀](../properties/t0.md).

## Proof

In a finite connected space, any two disjoint nontrivial connected subsets refute biconnectedness: taking a maximal connected subset $A$ containing the first and disjoint from the second forces $X \setminus A$ to be connected (otherwise a connected component of $X \setminus A$ disjoint from the second set could be adjoined to $A$). Because $X$ is finite and not extremally disconnected, in the specialization preorder there is a point $x_0$ with two inequivalent minimal specializations $a \rightsquigarrow x_0$ and $b \rightsquigarrow x_0$. If $X$ were not T₀, there would be distinct topologically indistinguishable points $u \neq v$. Then either $\{u, v\}$ is disjoint from one of the connected pairs $\{a, x_0\}$ or $\{b, x_0\}$, or one of $u, v$ equals $x_0$ while the other $w$ satisfies $b \rightsquigarrow x_0 \rightsquigarrow w$, giving the disjoint connected pairs $\{a, x_0\}$ and $\{b, w\}$—contradicting biconnectedness in every case. $\blacksquare$
