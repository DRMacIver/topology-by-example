---
name: 'Normal spaces that are locally an $n$-dimensional Euclidean half-space with a countable homeomorphism group are discrete'
kind: implication
hypotheses:
  - normal
  - locally-n-euclidean-half-space
  - countable-homeomorphism-group
conclusion: discrete
status: lean
lean: TopologyByExample.discrete_of_normal_locallyNEuclideanHalfSpace_countableHomeoGroup
---
## Statement

Every [normal](../properties/normal.md) space that is [locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md) and has a [countable homeomorphism group](../properties/countable-homeomorphism-group.md) is [discrete](../properties/discrete.md).

## Proof

Let $X$ be such a space, and let $n \in \mathbb{N}$ be the common dimension of its half-space charts.

*Case $n = 0$.* Every point $x \in X$ has an open neighbourhood $U$ homeomorphic to an open subset of a one-point space, forcing $U = \{x\}$. Thus every singleton is open, so $X$ is discrete.

*Case $n = k + 1$.* If $X$ is empty, then $X$ is vacuously discrete. Suppose $X$ is nonempty and pick $x_0 \in X$. Because $X$ [is locally a Euclidean half-space](locally-n-euclidean-half-space-implies-locally-euclidean-half-space.md), it [is locally metrizable](locally-euclidean-half-space-implies-locally-metrizable.md), [locally Hausdorff](locally-metrizable-implies-locally-hausdorff.md), and hence [T₁](locally-hausdorff-implies-t1.md). A normal T₁ space is regular, hence [Urysohn](t0-regular-implies-urysohn.md) (as every [T₁ space is T₀](t1-implies-t0.md)) and therefore [Hausdorff](urysohn-implies-t2.md).

Choose a half-space chart $e_0$ around $x_0$ mapping an open neighbourhood of $x_0$ homeomorphically onto an open subset of $\mathbb{R}^k \times [0, \infty)$. Choose $r_0>0$ so that the relative ball about $e_0(x_0)$ of radius $r_0$ lies in the chart image. Raising the last coordinate by $r_0/2$ gives an interior point $q_0$ with strictly positive last coordinate. Restricting to a smaller open ball in the $\ell_\infty$-norm about $q_0$ inside both the chart image and the positive half-space and rescaling yields an open subset $U \subseteq X$ and a homeomorphism $e : B(0, 1) \to U$ from the open unit ball in $\mathbb{R}^{k+1}$ (with the $\ell_\infty$-norm) onto $U$.

For each $s \in \mathbb{R}$, set
$$v(s) = \frac{1}{8} + \frac{1}{16}\cdot\frac{s}{1 + |s|} \in \left(0, \frac{1}{4}\right],$$
and let $a(s) = (v(s), \dots, v(s)) \in \mathbb{R}^{k+1}$, so $\|a(s)\| \le \frac{1}{4}$. Define $\psi_s : \mathbb{R}^{k+1} \to \mathbb{R}^{k+1}$ by
$$\psi_s(v) = v + \max\!\left(0, 1 - 2\|v\|\right) a(s).$$
Since $\|a(s)\| \le \frac{1}{4}$, the map $v \mapsto w - \max(0, 1 - 2\|v\|) a(s)$ is a $\frac{1}{2}$-contraction for every $w \in \mathbb{R}^{k+1}$, so by the Banach fixed-point theorem $\psi_s$ is a bijection of $\mathbb{R}^{k+1}$ satisfying $\psi_s(0) = a(s)$ and $\psi_s(v) = v$ whenever $\|v\| \ge \frac{1}{2}$. Clearly $\psi_s$ is continuous, and if $\psi_s(v_1) = w_1$ and $\psi_s(v_2) = w_2$, then because $v \mapsto \max(0, 1 - 2\|v\|)$ is $2$-Lipschitz and $\|a(s)\| \le \frac{1}{4}$ we have
$$\|v_1 - v_2\| \le \|w_1 - w_2\| + 2\|a(s)\|\,\|v_1 - v_2\| \le \|w_1 - w_2\| + \tfrac{1}{2}\|v_1 - v_2\|,$$
so $\|v_1 - v_2\| \le 2\|w_1 - w_2\|$; hence $\psi_s^{-1}$ is $2$-Lipschitz and $\psi_s$ is a homeomorphism of $\mathbb{R}^{k+1}$. Moreover, $\psi_s$ maps $B(0, 1)$ onto itself: if $\|v\| < \frac{1}{2}$ then $\|\psi_s(v)\| \le \|v\| + \|a(s)\| < \frac{3}{4} < 1$, while $\psi_s(v) = v$ for all $\|v\| \ge \frac{1}{2}$.

Conjugating $\psi_s|_{B(0, 1)}$ by $e$ and extending by the identity on $X \setminus U$ yields an autohomeomorphism $H_s$ of $X$: because $X$ is Hausdorff and $\overline{B}(0, \frac{1}{2}) \subseteq B(0, 1)$ is compact, the image $K = e(\overline{B}(0, \frac{1}{2}))$ is compact and hence closed in $X$, so $H_s$ and $H_s^{-1}$ are continuous on the open cover $\{U, X \setminus K\}$. Moreover, $H_s(e(0)) = e(a(s))$. Since $s \mapsto s / (1 + |s|)$ is injective on $\mathbb{R}$, the map $s \mapsto H_s$ injects the uncountable set $\mathbb{R}$ into $\mathrm{Homeo}(X)$, contradicting countability of the homeomorphism group. $\blacksquare$
