---
name: Strongly locally homogeneous spaces locally homeomorphic to a half-line are locally 1-Euclidean
kind: implication
hypotheses:
  - locally-half-line
  - strongly-locally-homogeneous
conclusion: locally-n-euclidean
status: lean
lean: TopologyByExample.locallyNEuclidean_of_locallyHalfLine_of_stronglyLocallyHomogeneous
---
## Statement

Every [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md) space that is [locally a Euclidean half-line](../properties/locally-half-line.md) is [locally $n$-Euclidean](../properties/locally-n-euclidean.md) (with $n = 1$).

## Proof

Let $x \in X$. We show that $x$ has an open neighbourhood homeomorphic to an open subset of $\mathbb{R}$. Choose a homeomorphism $e : W \to e(W)$ from an open neighbourhood $W$ of $x$ onto an open subset $e(W)$ of $[0, \infty)$. By strong local homogeneity, there is an open neighbourhood $U \subseteq W$ of $x$ such that for every $y \in U$ there exists a self-homeomorphism $h$ of $X$ with $h(x) = y$.

Because $e$ is an open embedding on $W$, the image $e(U)$ is open in $[0, \infty)$ and contains $e(x)$. Hence there exists $\varepsilon > 0$ such that the point $y_0 = e(x) + \varepsilon/2$ lies in $e(U)$. Since $e(x) \ge 0$ and $\varepsilon > 0$, we have $y_0 > 0$, so $y_0$ lies in the open interior $(0, \infty)$ of $[0, \infty)$. Put $y = e^{-1}(y_0) \in U$. Restricting $e$ to $W_0 = W \cap e^{-1}((0, \infty))$ gives a homeomorphism from an open neighbourhood of $y$ onto an open subset of $(0, \infty)$, which is open in $\mathbb{R}$.

Choosing a self-homeomorphism $h$ of $X$ with $h(x) = y$, the composite $e \circ h$ maps the open neighbourhood $h^{-1}(W_0)$ of $x$ homeomorphically onto the same open subset of $\mathbb{R}$. Thus every point of $X$ has an open neighbourhood homeomorphic to an open subset of $\mathbb{R}$. $\blacksquare$
