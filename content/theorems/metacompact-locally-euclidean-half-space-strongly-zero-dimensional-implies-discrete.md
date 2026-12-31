---
name: Metacompact strongly zero-dimensional locally Euclidean spaces with boundary are discrete
kind: implication
hypotheses: [metacompact, locally-euclidean-half-space, strongly-zero-dimensional]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_metacompact_of_locallyEuclideanHalf_of_stronglyZeroDimensional
---
## Statement

Every [metacompact](../properties/metacompact.md), [strongly zero-dimensional](../properties/strongly-zero-dimensional.md), [locally Euclidean (possibly with boundary)](../properties/locally-euclidean-half-space.md) space is [discrete](../properties/discrete.md).

## Proof

Suppose that $X$ is not discrete. By the
[existence of an open cube whose compact subsets are closed](metacompact-locally-euclidean-half-space-closed-compacta-cube.md),
there are $n\ge 1$, an open set $W\subseteq X$ and a homeomorphism
$\varphi:W\to(-1,1)^n$ such that every compact subset of $W$ is closed in $X$.
Write $\|\cdot\|$ for the maximum norm on $\mathbb R^n$ and $\overline{B}(0,r)$
for its closed ball of radius $r$ around $0$.

Let $K = \varphi^{-1}(\overline{B}(0, 1/2)) \subseteq W$ and $K' = \varphi^{-1}(\overline{B}(0, 3/4)) \subseteq W$; both are compact and hence closed in $X$. Define $f_A, f_B : X \to \mathbb{R}$ by
$$f_A(x) = \begin{cases} \min(1/2, \|\varphi(x)\|) & x \in W, \\ 1/2 & x \notin W, \end{cases} \qquad f_B(x) = \begin{cases} \min(1/4, |\|\varphi(x)\| - 1/2|) & x \in W, \\ 1/4 & x \notin W. \end{cases}$$
Both functions are continuous on the open sets $W$ and $X \setminus K'$ (which cover $X$), so both are continuous on $X$. Their zero sets are the centre $A = \{\varphi^{-1}(0)\}$ and the boundary sphere $B = \{\varphi^{-1}(t) : \|t\| = 1/2\}$, which are disjoint. Strong zero-dimensionality yields a clopen set $U \subseteq X$ with $A \subseteq U$ and $B \subseteq X \setminus U$, contradicting the connectedness of the closed ball $K$. $\blacksquare$
