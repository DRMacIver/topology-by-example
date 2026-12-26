---
value: true
status: lean
lean: TopologyByExample.KInterval.fixedPointProperty
---
Let $f : I_K \to I_K$ be continuous. The topology of $I_K$ is finer than the Euclidean topology, so $f$ is
continuous as a function from $I_K$ to $\mathbb{R}$. By the argument proving that $I_K$ is
[pseudocompact](pseudocompact.md), $f$ is then continuous for the Euclidean topology of $[-2, 2]$. So
$x \mapsto f(x) - x$ is a continuous function on the usual interval $[-2, 2]$. It is nonnegative at $-2$ and
nonpositive at $2$, so it vanishes at some $x$ by the intermediate value theorem, and $f(x) = x$. $\blacksquare$
