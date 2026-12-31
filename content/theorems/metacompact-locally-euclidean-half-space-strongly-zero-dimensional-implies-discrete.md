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

If $X$ is not discrete, some point $x_0$ has a chart of positive dimension $n + 1$, giving an open Euclidean ball $B_0 \subseteq \mathbb{R}^{n+1}$ embedded as an open set of $X$ (shifting into the interior $\mathbb{R}^n \times (0, \infty)$ if needed). Take a point-finite open refinement $\mathcal{V}$ of a cover of $X$ by open Hausdorff chart neighbourhoods. The closed sets $F_k = \{p \in B_0 : |\{v \in \mathcal{V} : p \in v\}| \le k\}$ cover $B_0$, so by the Baire category theorem some $F_k$ has nonempty interior; picking a point in that interior maximising the number of members of $\mathcal{V}$ containing it and shrinking to an open ball contained both in this interior and in the pullback of their intersection gives a nonempty open patch $W \subseteq X$ mapped homeomorphically by a chart $\varphi$ onto the open unit ball $B(0, 1) \subseteq \mathbb{R}^{n+1}$ such that every $v \in \mathcal{V}$ meeting $W$ contains all of $W$. Every compact subset $K \subseteq W$ is then closed in $X$ (any $y \notin K$ lies in some $v \in \mathcal{V}$, which either misses $W$ or contains $W$ and hence $K$ as a closed subset of the Hausdorff open set $v$).

Let $K = \varphi^{-1}(\overline{B}(0, 1/2)) \subseteq W$ and $K' = \varphi^{-1}(\overline{B}(0, 3/4)) \subseteq W$; both are compact and hence closed in $X$. Define $f_A, f_B : X \to \mathbb{R}$ by
$$f_A(x) = \begin{cases} \min(1/2, \|\varphi(x)\|) & x \in W, \\ 1/2 & x \notin W, \end{cases} \qquad f_B(x) = \begin{cases} \min(1/4, |\|\varphi(x)\| - 1/2|) & x \in W, \\ 1/4 & x \notin W. \end{cases}$$
Both functions are continuous on the open sets $W$ and $X \setminus K'$ (which cover $X$), so both are continuous on $X$. Their zero sets are the centre $A = \{\varphi^{-1}(0)\}$ and the boundary sphere $B = \{\varphi^{-1}(t) : \|t\| = 1/2\}$, which are disjoint. Strong zero-dimensionality yields a clopen set $U \subseteq X$ with $A \subseteq U$ and $B \subseteq X \setminus U$, contradicting the connectedness of the closed ball $K$. $\blacksquare$
