---
name: Completely regular F-spaces are α₁
kind: implication
hypotheses: [completely-regular, f-space]
conclusion: alpha-1
status: lean
lean: TopologyByExample.alphaOne_of_completelyRegular_of_fSpace
---
## Statement

Every [completely regular](../properties/completely-regular.md) [$F$-space](../properties/f-space.md) is [$\alpha_1$](../properties/alpha-1.md).

## Proof

The Kolmogorov quotient $q:X\to Q$ gives a
[completely regular](kolmogorov-quotient-completely-regular.md)
[$F$-space](kolmogorov-quotient-f-space.md). As $Q$ is also $T_0$,
it is functionally Hausdorff and therefore
[sequentially discrete](functionally-hausdorff-f-space-implies-sequentially-discrete.md).

Let $(S_n)_{n\in\mathbb N}$ be countably infinite sets converging to $x$.
For each $n$ enumerate $S_n$ without repetitions. The resulting sequence
converges to $x$, so its image in $Q$ converges to $q(x)$ and is
eventually equal to $q(x)$. Thus $T_n=S_n\cap q^{-1}(\{q(x)\})$ omits
only finitely many points of $S_n$.

The union $T=\bigcup_n T_n$ is countably infinite and misses only
finitely many points of each $S_n$. Every neighbourhood of $x$ contains
the whole fibre of $q(x)$, so $T$ converges to $x$. $\blacksquare$
