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

Let $q : X \to Q$ be the Kolmogorov ($T_0$) quotient identifying topologically indistinguishable points. Because $q$ is continuous and open and every open set in $X$ is saturated under indistinguishability, $q$ preserves and reflects openness, closedness, zero sets, and cozero sets. In particular, $Q$ is completely regular and $T_0$ (hence Tychonoff) and an $F$-space, so $Q$ has no nontrivial convergent sequence (see [functionally Hausdorff $F$-spaces are sequentially discrete](functionally-hausdorff-f-space-implies-sequentially-discrete.md)).

To verify $\alpha_1$ in $X$, let $(a_{n,k})_{k \in \mathbb{N}}$ ($n \in \mathbb{N}$) be countably many sequences in $X$ each converging to $x$ (or equivalently, sets $S_n$ each converging to $x$ in the sense that every neighbourhood of $x$ contains all but finitely many points of $S_n$). For each $n$, the image $q(S_n)$ converges to $q(x)$ in $Q$, so $q(S_n) \setminus \{q(x)\}$ is finite; thus only finitely many points of $S_n$ fail to be topologically indistinguishable from $x$. Removing those finitely many points leaves a tail $T_n \subseteq S_n$ whose points are all indistinguishable from $x$ and hence belong to every open neighbourhood of $x$. The union $T = \bigcup_{n \in \mathbb{N}} T_n$ therefore lies in every neighbourhood of $x$, so it contains all but finitely many points (in fact all points) of $T_n$ for every $n$ and converges to $x$. Hence $X$ is $\alpha_1$. $\blacksquare$
