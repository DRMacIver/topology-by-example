---
value: false
status: lean
lean: TopologyByExample.CircleHalfPlaneCluster.Space.not_weakHausdorffSpace
---
Let $\mathbb{N}^+$ be the one-point compactification of the discrete space $\mathbb{N}$ with point
at infinity $\infty$, which is compact and Hausdorff. Define $f : \mathbb{N}^+ \to E$ by
$f(\infty) = d_0$ and $f(n) = d_{n+2}$. For any $U \in \tau$: if $d_0 \notin U$, then
$f^{-1}(U) \subseteq \mathbb{N}$ is open in $\mathbb{N}^+$; if $d_0 \in U$, then $D \setminus U$ is
finite, so $\mathbb{N}^+ \setminus f^{-1}(U)$ is finite and $f^{-1}(U)$ is open in $\mathbb{N}^+$.
Thus $f$ is continuous.

However, $f(\mathbb{N}^+) = D \setminus \{d_1\}$ is not closed in $\tau$: its complement contains
$d_1 \in D$ yet misses the infinite subset $\{d_{n+2} : n \in \mathbb{N}\}$ of $D$. $\blacksquare$
