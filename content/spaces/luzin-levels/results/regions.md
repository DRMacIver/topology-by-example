---
name: Open regions of condensation at bounded heights
order: 2
status: lean
lean: TopologyByExample.LuzinLevels.regions
---
## Statement

For $A$ in the [space of Luzin levels](../index.md), let
$A_n=\{x\in A:h(x)\le n\}$. Fix a countable basis $(B_i)$ of nonempty
open subsets of the ordinary line. There are open sets $V_n$ in the
line such that all but countably many points of $A$ have labels in
$\bigcup_n V_n$, and $A_n\cap p^{-1}(B_i)$ is uncountable whenever
$B_i\subseteq V_n$.

## Proof

Let $O_n$ be the union of the basic sets $B_i$ for which
$A_n\cap p^{-1}(B_i)$ is countable, and let
$V_n=\mathbb R\setminus\overline{O_n}$. A basic set inside $V_n$
cannot have countable trace. There are only countably many points
of $A_n$ over $O_n$ by countability of the basis, and only countably
many over the boundary of $O_n$ by the
[Luzin condition](labels.md), since the boundary is closed and
nowhere dense. Taking the union of these exceptions over $n$ gives
the claim. $\blacksquare$
