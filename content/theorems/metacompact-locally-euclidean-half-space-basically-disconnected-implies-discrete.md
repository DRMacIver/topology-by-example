---
name: Metacompact basically disconnected locally Euclidean spaces with boundary are discrete
kind: implication
hypotheses: [metacompact, locally-euclidean-half-space, basically-disconnected]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_metacompact_of_locallyEuclideanHalf_of_basicallyDisconnected
---
## Statement

Every [metacompact](../properties/metacompact.md), [basically disconnected](../properties/basically-disconnected.md), [locally Euclidean (possibly with boundary)](../properties/locally-euclidean-half-space.md) space is [discrete](../properties/discrete.md).

## Proof

If $X$ is not discrete, some point $x_0$ has a chart of positive dimension $n + 1$, giving an open Euclidean ball $B_0 \subseteq \mathbb{R}^{n+1}$ embedded as an open set of $X$ via a chart $\varphi_0$ (shifting into the interior $\mathbb{R}^n \times (0, \infty)$ if $x_0$ lies on the boundary). Cover $X$ by open Hausdorff chart neighbourhoods and take a point-finite open refinement $\mathcal{V}$. Writing $F_k$ for the set of points in $B_0$ whose images belong to at most $k$ members of $\mathcal{V}$, each $F_k$ is closed in $B_0$ (a point outside $F_k$ lies in $k + 1$ open members of $\mathcal{V}$, whose intersection pulls back to an open neighbourhood in $B_0$ disjoint from $F_k$). By the Baire category theorem, some $F_k$ has nonempty interior; choosing a point in that interior maximising the finite number of members of $\mathcal{V}$ containing it, and restricting to an open ball contained both in this interior and in the pullback of their intersection, yields a nonempty open patch $W \subseteq X$ mapped homeomorphically by a chart $\varphi$ onto the open unit ball $B(0, 1) \subseteq \mathbb{R}^{n+1}$ such that every member of $\mathcal{V}$ meeting $W$ contains all of $W$. Every compact subset $K \subseteq W$ is then closed in $X$: for any $y \in X \setminus K$, pick $v \in \mathcal{V}$ containing $y$; if $v$ misses $W$ then $v$ separates $y$ from $K$, and otherwise $W \subseteq v$, so $K$ is closed in the Hausdorff open set $v$, yielding an open neighbourhood of $y$ in $X$ missing $K$.

Let $K = \varphi^{-1}(\overline{B}(0, 1/2)) \subseteq W$, which is compact and hence closed in $X$. Define $f : X \to \mathbb{R}$ by $f(x) = \max(0, 1/2 - \|\varphi(x)\|)$ for $x \in W$ and $f(x) = 0$ for $x \notin W$. Because $f$ is continuous on the open set $W$ and vanishes identically on the open set $X \setminus K$, and $W \cup (X \setminus K) = X$, $f$ is continuous on $X$. Its cozero set $U = \{f \neq 0\} = \varphi^{-1}(B(0, 1/2))$ lies in $K$, so $\overline{U} \subseteq K$. Any point $p \in W$ with $\|\varphi(p)\| = 1/2$ belongs to $\overline{U}$ as a limit from inside $B(0, 1/2)$, yet every open neighbourhood of $p$ meets points of $W$ with $\|\varphi(x)\| > 1/2$, which lie outside $K$ and hence outside $\overline{U}$. Thus $\overline{U}$ is not open, contradicting basic disconnectedness. $\blacksquare$
