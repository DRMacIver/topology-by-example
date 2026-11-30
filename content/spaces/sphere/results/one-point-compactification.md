---
name: The one-point compactification of the plane
status: lean
lean: TopologyByExample.Sphere.nonempty_onePoint_plane_homeomorph
order: 1
---
## Statement

The sphere $S^2$ is homeomorphic to the one-point compactification
$\mathbb{R}^2 \cup \{\infty\}$ of the plane $\mathbb{R} \times \mathbb{R}$.

## Proof

Define $h : \mathbb{R}^2 \cup \{\infty\} \to S^2$ by $h(u) = \sigma^{-1}(u)$, the
inverse of stereographic projection from the north pole $N$, and $h(\infty) = N$.
It is a bijection, since $\sigma^{-1}$ is a bijection of $\mathbb{R}^2$ onto
$S^2 \setminus \{N\}$. It is continuous at each point of $\mathbb{R}^2$, since
$\mathbb{R}^2$ is open in $\mathbb{R}^2 \cup \{\infty\}$ and $\sigma^{-1}$ is
continuous. It is continuous at $\infty$: as $|u| \to \infty$,
$$\sigma^{-1}(u) = \frac{(2u, |u|^2 - 1)}{|u|^2 + 1} \to (0, 0, 1) = N,$$
so for each neighbourhood $W$ of $N$ there is $R$ with $\sigma^{-1}(u) \in W$ for
$|u| > R$, and $\{\infty\} \cup \{u : |u| > R\}$ is a neighbourhood of $\infty$, its
complement, the closed disc of radius $R$, being compact. A continuous bijection
from a compact space onto a Hausdorff space is a homeomorphism, and
$\mathbb{R}^2 \cup \{\infty\}$ is compact. $\blacksquare$
