---
value: true
status: lean
lean: TopologyByExample.OpenProblems.Solutions.ErdosHomogeneity.op5571
---
By the [Boolean coordinates](results/boolean-coordinates.md), the space is homeomorphic to the set $B \subseteq \ell^2$ of square-summable families $(b_{k,j})$ with $b_{k,j} \in \{0, 1/(k+1)\}$. Let $x, y \in B$. For $z \in B$ let $\varphi(z)$ be obtained from $z$ by replacing $z_{k,j}$ with $1/(k+1) - z_{k,j}$ at every pair $(k,j)$ with $x_{k,j} \ne y_{k,j}$. At these pairs $|\varphi(z)_{k,j} - z_{k,j}| = 1/(k+1) = |x_{k,j} - y_{k,j}|$, so $\varphi(z) - z$ is square-summable and $\varphi(z) \in B$. The map $\varphi$ preserves distances and is its own inverse, so it is a homeomorphism of $B$. It exchanges $x$ and $y$. $\blacksquare$
