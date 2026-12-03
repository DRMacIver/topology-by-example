---
name: Homeomorphisms from controlled approximate inverse sequences
kind: general
status: lean
lean: TopologyByExample.InverseApproximation.ApproximateSystem.homeomorph
references:
  - {source: nadler-continuum-theory, locator: "12.18, pp. 243–246"}
---
## Statement

Let $X$ be a compact topological space. For each $n \in \mathbb{N}$, let $f_n : I \to I$ be continuous, let $g_n : X \to I$ be a continuous surjection, and let $r_n > 0$. For $i \le n$, put
$$A_{i,n} = f_i \circ \dots \circ f_{n-1} \circ g_n,$$
with $A_{i,i} = g_i$. Suppose that
$$|A_{i,n}(x) - A_{i,n+1}(x)| \le \frac{r_i}{2 \cdot 2^n} \qquad \text{for all } i \le n \text{ and } x \in X,$$
and that for any distinct $x, y \in X$ there exists $i \in \mathbb{N}$ with $|g_i(x) - g_i(y)| > 2 r_i$. Then $X$ is homeomorphic to the inverse limit
$$L = \{(z_n)_{n \in \mathbb{N}} \in I^{\mathbb{N}} : f_n(z_{n+1}) = z_n \text{ for all } n \in \mathbb{N}\}$$
equipped with the subspace topology from $I^{\mathbb{N}}$.

## Proof

Extend the definition by setting $A_{i,n} = g_i$ for $n < i$. For every $k < i$ we have $A_{i,k} = g_i = A_{i,k+1}$, so the step bound
$$|A_{i,k}(x) - A_{i,k+1}(x)| \le \frac{r_i}{2 \cdot 2^k}$$
holds for all $k \in \mathbb{N}$ and all $x \in X$. Because the right-hand side is summable in $k$, each sequence $(A_{i,n})_{n \in \mathbb{N}}$ is uniformly Cauchy and hence converges uniformly on $X$ to a continuous function $\varphi_i : X \to I$, with tail estimate
$$|A_{i,n}(x) - \varphi_i(x)| \le \sum_{k=n}^{\infty} \frac{r_i}{2 \cdot 2^k} = r_i 2^{-n} \qquad (n \in \mathbb{N},\ x \in X).$$
For $n \ge i + 1$, the definition gives $f_i \circ A_{i+1,n} = A_{i,n}$. Passing to the limit as $n \to \infty$ using the continuity of $f_i$ yields $f_i \circ \varphi_{i+1} = \varphi_i$. Thus $\varphi(x) = (\varphi_i(x))_{i \in \mathbb{N}}$ defines a continuous map $\varphi : X \to L$.

*Injectivity.* Setting $n = 0$ in the tail estimate gives $|g_i(x) - \varphi_i(x)| \le r_i$ for every $i \in \mathbb{N}$ and $x \in X$. If $\varphi(x) = \varphi(y)$, then $\varphi_i(x) = \varphi_i(y)$ for all $i$, so the triangle inequality gives
$$|g_i(x) - g_i(y)| \le |g_i(x) - \varphi_i(x)| + |\varphi_i(y) - g_i(y)| \le 2 r_i$$
for every $i$. The separation hypothesis therefore forces $x = y$.

*Surjectivity.* Fix $z = (z_n)_{n \in \mathbb{N}} \in L$ and a coordinate $i \in \mathbb{N}$. For each $n \ge i$, since $g_n$ is surjective, choose $x_n \in X$ with $g_n(x_n) = z_n$. Compatibility of $z$ gives
$$A_{i,n}(x_n) = (f_i \circ \dots \circ f_{n-1})(z_n) = z_i,$$
and the tail estimate yields $|z_i - \varphi_i(x_n)| = |A_{i,n}(x_n) - \varphi_i(x_n)| \le r_i 2^{-n} \to 0$ as $n \to \infty$. Since $X$ is compact, $\varphi_i(X)$ is compact and hence closed in the Hausdorff space $I$, so $z_i \in \varphi_i(X)$. Because $z_i$ lies in the $i$-th coordinate projection of the compact subset $\varphi(X) \subseteq L$ for every $i \in \mathbb{N}$, and compact subsets of $L$ are [determined by their coordinate projections](compact-subsets-inverse-limit-projections.md), we conclude that $z \in \varphi(X)$.

Since $\varphi : X \to L$ is a continuous bijection from the compact space $X$ to the Hausdorff space $L$, it is a homeomorphism. $\blacksquare$
