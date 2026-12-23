---
name: σ-compact Hausdorff spaces of second category have nonconstant continuous functions
kind: implication
hypotheses: [t2, sigma-compact, second-category]
conclusion: ~strongly-connected
conditions: [nontrivial]
status: lean
lean: TopologyByExample.not_stronglyConnectedSpace_of_sigmaCompactSpace
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md) and [σ-compact](../properties/sigma-compact.md) space of [second category](../properties/second-category.md) with at least two points. Then $X$ is not [strongly connected](../properties/strongly-connected.md).

## Proof

The space $X$ is a union of countably many compact sets. They are closed, since $X$ is Hausdorff. They are not all nowhere dense, because $X$ is of second category. So there are a compact set $K$ and a point $x$ in the interior of $K$.

Let $y$ be a point of $X$ with $y\ne x$, and let $U$ be the interior of $K$ without the point $y$. The set $U$ is open in $X$ and contains $x$. The compact Hausdorff space $K$ is normal, and $K\setminus U$ and $\{x\}$ are disjoint closed subsets of $K$. By Urysohn's lemma there is a continuous function $f:K\to[0,1]$ with $f(x)=1$ that vanishes on $K\setminus U$. We extend $f$ to a function $g$ on $X$ with the value $0$ at all points of $X\setminus K$.

The function $g$ is continuous on the closed set $K$, and it vanishes on the closed set $X\setminus U$. These two sets cover $X$. So $g$ is continuous. We have $g(x)=1$ and $g(y)=0$. So $X$ is not strongly connected. $\blacksquare$
