---
name: 'Marked points on the frontiers of varying sets'
kind: general
concerns: {properties: [compact, t2, pseudometrizable]}
status: lean
lean: TopologyByExample.isGδ_setOf_forall_mem_frontier
---
## Statement

Let $X$ be Hausdorff and $Y$ a pseudometric space. For $x\in X$ let
$K_x\subseteq Y$, with $\{x:y\in K_x\}$ closed for every $y\in Y$.
Let $S\subseteq X\times Y$ be compact with $S_x=\{y:(x,y)\in S\}\subseteq K_x$.
Then $\{x:S_x\subseteq\partial K_x\}$ is a $G_\delta$ subset of $X$.

## Proof

For fixed $r>0$, consider the pairs $(x,y)\in S$ satisfying
$B(y,r)\subseteq K_x$. This condition cuts out a closed subset of $S$.
Indeed, for each $z\in Y$ it requires $d(y,z)\ge r$ or $z\in K_x$, a union
of two closed conditions. Projecting onto $X$ gives a compact and hence
closed set. A fibre fails the frontier condition exactly when its parameter
belongs to one of these projections for $r=1/n$, $n\ge1$. $\blacksquare$
