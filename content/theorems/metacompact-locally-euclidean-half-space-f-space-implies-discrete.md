---
name: Metacompact F-spaces that are locally Euclidean with boundary are discrete
kind: implication
hypotheses: [metacompact, locally-euclidean-half-space, f-space]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_metacompact_of_locallyEuclideanHalf_of_fSpace
---
## Statement

Every [metacompact](../properties/metacompact.md) [$F$-space](../properties/f-space.md) that is [locally Euclidean (possibly with boundary)](../properties/locally-euclidean-half-space.md) is [discrete](../properties/discrete.md).

## Proof

Suppose that $X$ is not discrete. By the
[existence of an open cube whose compact subsets are closed](metacompact-locally-euclidean-half-space-closed-compacta-cube.md),
there are $n\ge 1$, an open set $W\subseteq X$ and a homeomorphism
$\varphi:W\to(-1,1)^n$ such that every compact subset of $W$ is closed in $X$.
Write $\|\cdot\|$ for the maximum norm on $\mathbb R^n$ and $\overline{B}(0,r)$
for its closed ball of radius $r$ around $0$. Write $t_0$ for the first coordinate of $t\in\mathbb R^n$.

Let $K = \varphi^{-1}(\overline{B}(0, 1/2)) \subseteq W$, which is compact and hence closed in $X$. Define $f_1, f_2 : X \to \mathbb{R}$ by
$$f_1(x) = \max(0, \varphi(x)_0)\max(0, 1/2 - \|\varphi(x)\|), \qquad f_2(x) = \max(0, -\varphi(x)_0)\max(0, 1/2 - \|\varphi(x)\|)$$
for $x \in W$, and $f_1(x) = f_2(x) = 0$ for $x \notin W$. Both are continuous on the open sets $W$ and $X \setminus K$, whose union is $X$, so both are continuous on $X$. Their cozero sets $\{f_1 \neq 0\}$ and $\{f_2 \neq 0\}$ are disjoint, yet the centre $\varphi^{-1}(0)$ lies in the closure of both (approaching along the positive and negative first coordinate axis), contradicting the $F$-space condition. $\blacksquare$
