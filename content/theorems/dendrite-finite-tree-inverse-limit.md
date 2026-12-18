---
name: Dendrites as inverse limits of finite arc hulls
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.exists_finiteTree_inverseLimit_homeomorph
references:
- source: nadler-continuum-theory
  locator: 10.27, pp. 176–177; 10.33, p. 179
---
## Statement

Let $X$ be a compact metric [locally path connected](../properties/locally-path-connected.md) [injectively path connected](../properties/injectively-path-connected.md) space containing no [simple closed curve](no-circle-unique-arcs.md), and fix a point $a \in X$. For each finite subset $F \subseteq X$, let $H(F) = \{a\} \cup \bigcup_{y \in F} [a, y]$ be its rooted arc hull, where $[a, y]$ is the [unique arc](no-circle-unique-arcs.md) from $a$ to $y$ (with $[a, a] = \{a\}$), and let $r_{H(F)} : X \to H(F)$ be its [first-point retraction](dendrite-first-point-map-continuous.md). For each $n \in \mathbb{N}$, let $F_n \subseteq X$ be a finite set such that for every finite $G \supseteq F_n$ the retraction $r_{H(G)}$ moves every point by less than $1/(n + 1)$, and put
$$H_n = H\left(\bigcup_{j \le n} F_j\right), \qquad f_n = r_{H_n}|_{H_{n+1}} : H_{n+1} \to H_n.$$
Then $X$ is homeomorphic to the inverse limit $\varprojlim (H_n, f_n)$.

## Proof

Such finite sets $F_n$ exist by [finite-hull approximation](finite-arc-hull-approximation.md). Each $H_n$ is a finite union of compact connected arcs containing $a$, so each $H_n$ is nonempty, compact, closed, and connected, and $H_n \subseteq H_{n+1}$. Because [first-point retractions onto nested targets commute](nested-dendrite-retractions.md), we have $f_n(r_{H_{n+1}}(x)) = r_{H_n}(x)$ for all $x \in X$ and $n \in \mathbb{N}$, so
$$\Phi(x) = (r_{H_n}(x))_{n \in \mathbb{N}}$$
defines a continuous map $\Phi : X \to \varprojlim (H_n, f_n)$.

*Injectivity.* Since $F_n \subseteq \bigcup_{j \le n} F_j$, every $x \in X$ satisfies $d(r_{H_n}(x), x) < 1/(n + 1)$. If $\Phi(x) = \Phi(y)$, then $r_{H_n}(x) = r_{H_n}(y)$ for every $n \in \mathbb{N}$, so the triangle inequality gives
$$d(x, y) \le d(x, r_{H_n}(x)) + d(r_{H_n}(y), y) < \frac{2}{n + 1}$$
for all $n \in \mathbb{N}$, forcing $x = y$.

*Surjectivity and homeomorphism.* For each $n \in \mathbb{N}$ and $z \in H_n$, we have $r_{H_n}(z) = z$, so the $n$-th coordinate projection of $\Phi(X)$ is all of $H_n$. The image $\Phi(X)$ is a compact subset of the inverse limit of the Hausdorff spaces $H_n$. Because [compact subsets of inverse limits are determined by their projections](compact-subsets-inverse-limit-projections.md), every point of $\varprojlim (H_n, f_n)$ belongs to $\Phi(X)$, so $\Phi$ is surjective. Being a continuous bijection from the compact space $X$ onto the Hausdorff space $\varprojlim (H_n, f_n)$, $\Phi$ is a homeomorphism. $\blacksquare$
