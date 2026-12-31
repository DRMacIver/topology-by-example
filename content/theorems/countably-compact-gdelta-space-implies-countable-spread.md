---
name: Countably compact $G_\delta$-spaces have countable spread
kind: implication
hypotheses: [countably-compact, gdelta-space]
conclusion: countable-spread
status: lean
lean: TopologyByExample.countableSpread_of_countablyCompact_of_gDeltaSpace
---
## Statement

Every [countably compact](../properties/countably-compact.md) [$G_\delta$-space](../properties/gdelta-space.md) has [countable spread](../properties/countable-spread.md).

## Proof

Every $G_\delta$-space is [$R_0$](gdelta-space-implies-r0.md), so the [Kolmogorov quotient is $T_1$](kolmogorov-quotient-r0.md).
This quotient $X_0$ is [countably compact](kolmogorov-quotient-countably-compact.md)
and a [$G_\delta$-space](kolmogorov-quotient-gdelta-space.md).
It suffices to show that $X_0$ has
[countable spread](kolmogorov-quotient-countable-spread.md).

Let $D \subseteq X_0$ be any discrete subspace. For each $x \in D$, pick an open set $U_x$ with $U_x \cap D = \{x\}$, and set $U = \bigcup_{x \in D} U_x$ and $F = \overline{D}$. Then $D = U \cap F$: indeed, $D \subseteq U \cap F$, and if $y \in U \cap F$ then $y \in U_x$ for some $x \in D$; since $y \in \overline{D}$, every open neighbourhood of $y$ meets $D$, and intersecting with $U_x$ forces $x$ to lie in every open neighbourhood of $y$, so $y = x$ because $X_0$ is $T_1$. Because $X_0$ is a $G_\delta$-space, the closed set $X_0 \setminus U$ equals $\bigcap_{n \in \mathbb{N}} V_n$ for some open sets $V_n$. Therefore $D = \bigcup_{n \in \mathbb{N}} (F \setminus V_n)$ is a countable union of closed discrete subsets. By [countable compactness](countably-compact-implies-limit-point-compact.md), every infinite subset of $X_0$ has a limit point, so each closed discrete set $F \setminus V_n$ is finite. Hence $D$ is countable, so $X_0$ has countable spread, and therefore so does $X$. $\blacksquare$
