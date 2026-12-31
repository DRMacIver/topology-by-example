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

If $X$ is not discrete, some point $x_0$ has a chart of positive dimension $n + 1$, giving an open Euclidean ball $B_0 \subseteq \mathbb{R}^{n+1}$ embedded as an open set of $X$ (shifting into the interior $\mathbb{R}^n \times (0, \infty)$ if needed). Take a point-finite open refinement $\mathcal{V}$ of a cover of $X$ by open Hausdorff chart neighbourhoods. The closed sets $F_k = \{p \in B_0 : |\{v \in \mathcal{V} : p \in v\}| \le k\}$ cover $B_0$, so by the Baire category theorem some $F_k$ has nonempty interior; picking a point in that interior maximising the number of members of $\mathcal{V}$ containing it and shrinking to an open ball contained both in this interior and in the pullback of their intersection gives a nonempty open patch $W \subseteq X$ mapped homeomorphically by a chart $\varphi$ onto the open unit ball $B(0, 1) \subseteq \mathbb{R}^{n+1}$ such that every $v \in \mathcal{V}$ meeting $W$ contains all of $W$. Every compact subset $K \subseteq W$ is then closed in $X$ (any $y \notin K$ lies in some $v \in \mathcal{V}$, which either misses $W$ or contains $W$ and hence $K$ as a closed subset of the Hausdorff open set $v$).

Let $K = \varphi^{-1}(\overline{B}(0, 1/2)) \subseteq W$, which is compact and hence closed in $X$. Define $f_1, f_2 : X \to \mathbb{R}$ by
$$f_1(x) = \max(0, \varphi(x)_0)\max(0, 1/2 - \|\varphi(x)\|), \qquad f_2(x) = \max(0, -\varphi(x)_0)\max(0, 1/2 - \|\varphi(x)\|)$$
for $x \in W$, and $f_1(x) = f_2(x) = 0$ for $x \notin W$. Both are continuous on the open sets $W$ and $X \setminus K$, whose union is $X$, so both are continuous on $X$. Their cozero sets $\{f_1 \neq 0\}$ and $\{f_2 \neq 0\}$ are disjoint, yet the centre $\varphi^{-1}(0)$ lies in the closure of both (approaching along the positive and negative first coordinate axis), contradicting the $F$-space condition. $\blacksquare$
