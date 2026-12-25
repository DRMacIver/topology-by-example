---
name: Locally countable $R_0$ spaces are aspherical
kind: implication
hypotheses: [locally-countable, r0]
conclusion: aspherical
status: lean
lean: TopologyByExample.asphericalSpace_of_locallyCountable_of_r0
---
## Statement

Every [locally countable](../properties/locally-countable.md) [$R_0$](../properties/r0.md) space is [aspherical](../properties/aspherical.md).

## Proof

Because $X$ is $R_0$, its Kolmogorov quotient $X_0$ is $T_1$. Local countability passes to $X_0$, and $X_0$ is totally path-disconnected: for any path $p : [0, 1] \to X_0$, the compact image $p([0, 1])$ is covered by finitely many countable open neighbourhoods and is therefore countable; if $p$ were non-constant, then since $X_0$ is $T_1$, the nonempty closed fibres $p^{-1}(\{y\})$ ($y \in p([0, 1])$) would partition $[0, 1]$ into countably many (at least two) pairwise disjoint nonempty closed sets, contradicting Sierpiński's theorem. Every [totally path-disconnected space is aspherical](totally-path-disconnected-implies-aspherical.md), and asphericity passes back along the Kolmogorov quotient map $X \to X_0$. $\blacksquare$
