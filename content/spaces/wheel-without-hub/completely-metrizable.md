---
value: true
status: lean
lean: instance
---
Identify $\mathbb{R}^2$ with $\mathbb{C}$ and let $R$ denote $\mathbb{C}$
equipped with the [radial metric](../radial-metric/index.md) $d_R$. Writing
each point $z \in X$ in polar form as $z = ru$ with $0 < r \le 1$ and
$|u| = 1$, define $\Phi : X \to \mathbb{C} \times R$ by
$$\Phi(ru) = \bigl(ru, (r^{-1} - 1)u\bigr),$$
where the first factor $\mathbb{C}$ carries the Euclidean topology. We show
that $\Phi$ is a homeomorphism onto the closed subset
$$\Gamma = \{(z, w) \in \mathbb{C} \times R : |z|(|w| + 1) = 1 \text{ and } |z| w = |w| z\}$$
of $\mathbb{C} \times R$.

*$\Phi$ maps $X$ bijectively onto $\Gamma$.* For $z = ru \in X$, the point
$w = (r^{-1} - 1)u$ satisfies $|w| = r^{-1} - 1$, so $|z|(|w| + 1) = 1$ and
$|z|w = (1 - r)u = |w|z$. Conversely, for $(z, w) \in \Gamma$, the first
equation forces $0 < |z| \le 1$ (so $z \in X$) and $|w| = |z|^{-1} - 1$;
the second equation then uniquely determines
$w = (|z|^{-1} - 1)(z/|z|)$, with $w = 0$ precisely when $|z| = 1$.

*$\Phi : X \to \Gamma$ is a homeomorphism.* The first coordinate of $\Phi$
is continuous because the wheel topology refines the Euclidean topology.
For the second coordinate $z \mapsto (|z|^{-1} - 1)(z/|z|)$ into $R$, along
each open interior spoke $\{ru : 0 < r < 1\}$ the direction $u$ is fixed and
$d_R$ agrees with the Euclidean metric on the ray, so continuity follows from
continuity of $r \mapsto r^{-1} - 1$. At a rim point $v$ ($|v| = 1$), the
second coordinate vanishes and satisfies
$d_R\bigl((|z|^{-1} - 1)(z/|z|), 0\bigr) = |z|^{-1} - 1 \to 0$ as $z \to v$
in the Euclidean topology, which agrees with the wheel topology at rim points.

For continuity of $\Phi^{-1}$, check preimages of the two kinds of
generators of the wheel topology. Every Euclidean open subset of $X$ pulls
back to an open set in $\Gamma$ under the continuous first projection
$(z, w) \mapsto z$. For an open radial interval $\{ru : a < r < b\}$ with
$|u| = 1$ and $0 \le a < b \le 1$, its preimage in $\Gamma$ consists of all
$(z, w) \in \Gamma$ with $a < |z| < b$ and $w$ on the open positive ray
$\{tu : t > 0\}$ (since $|z| < b \le 1$ forces $|w| = |z|^{-1} - 1 > 0$).
Both conditions are open in $\mathbb{C} \times R$, because the open positive
ray $\{tu : t > 0\}$ is open in the radial metric topology.

*$\Gamma$ is closed and completely metrizable.* Because the identity map
from $R$ to Euclidean $\mathbb{C}$ is continuous, the two equations defining
$\Gamma$ cut out a closed subset of $\mathbb{C} \times R$. Both Euclidean
$\mathbb{C}$ and the radial metric space $R$ are
[completely metrizable](../radial-metric/completely-metrizable.md), so their
product $\mathbb{C} \times R$ is completely metrizable, and hence so is its
closed subspace $\Gamma \cong X$. $\blacksquare$
