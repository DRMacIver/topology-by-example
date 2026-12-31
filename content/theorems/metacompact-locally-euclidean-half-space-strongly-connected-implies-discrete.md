---
name: Metacompact strongly connected locally Euclidean spaces with boundary are discrete
kind: implication
hypotheses: [metacompact, locally-euclidean-half-space, strongly-connected]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_metacompact_of_locallyEuclideanHalf_of_stronglyConnected
---
## Statement

Every [metacompact](../properties/metacompact.md), [strongly connected](../properties/strongly-connected.md), [locally Euclidean (possibly with boundary)](../properties/locally-euclidean-half-space.md) space is [discrete](../properties/discrete.md).

## Proof

Suppose that $X$ is not discrete. By the
[existence of an open cube whose compact subsets are closed](metacompact-locally-euclidean-half-space-closed-compacta-cube.md),
there are $n\ge 1$, an open set $W\subseteq X$ and a homeomorphism
$\varphi:W\to(-1,1)^n$ such that every compact subset of $W$ is closed in $X$.
Write $\|\cdot\|$ for the maximum norm on $\mathbb R^n$ and $\overline{B}(0,r)$
for its closed ball of radius $r$ around $0$.

Let $K = \varphi^{-1}(\overline{B}(0, 1/2)) \subseteq W$, which is compact and hence closed in $X$. Define $f : X \to \mathbb{R}$ by $f(x) = \max(0, 1/2 - \|\varphi(x)\|)$ for $x \in W$ and $f(x) = 0$ for $x \notin W$. Since $f$ is continuous on the open sets $W$ and $X \setminus K$, whose union is $X$, it is continuous on $X$. It takes value $1/2$ at $\varphi^{-1}(0)$ and value $0$ at points of $W$ with $\|\varphi(x)\| = 1/2$, contradicting strong connectedness. $\blacksquare$
