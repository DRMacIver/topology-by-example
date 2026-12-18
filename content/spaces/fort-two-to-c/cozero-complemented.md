---
value: false
status: lean
lean: TopologyByExample.SemilatticeSeedCompletions.fortTwoToC_not_cozeroComplementedSpace
---
Choose a countably infinite set $A = \{x_0, x_1, \dots\}$ of isolated points. The function sending $x_n$ to $(n + 1)^{-1}$ and every other point to $0$ is continuous, so $A$ is a cozero set. Suppose $V = \{z : g(z) \neq 0\}$ is a disjoint cozero set with $A \cup V$ dense. Since every isolated point not in $A$ is open, $V$ must contain all isolated points outside $A$. If $g(\infty) = 0$, continuity at $\infty$ forces $\{x : |g(x)| \ge (n + 1)^{-1}\}$ to be finite for each $n$, making $V$ countable and contradicting the uncountability of the discrete part. If $g(\infty) \neq 0$, then $V$ is a cofinite neighbourhood of $\infty$, which must meet the infinite set $A$, contradicting $A \cap V = \emptyset$. $\blacksquare$
