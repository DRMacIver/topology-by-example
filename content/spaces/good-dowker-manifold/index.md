---
name: Good’s Dowker manifold
aliases: []
construction: base
requires:
- club-guessing-star
lean:
  type: TopologyByExample.GoodManifold.Space required_pos_club_2d_guessing_2d_star
  module: TopologyByExample.Spaces.ChartWGroup.Results
forms:
  subject: Good’s Dowker manifold
references:
- source: good-1996-dowker-manifolds
  locator: Example 3.3 and Claim 3.4, pp. 10–11; Section 1, p. 2
conditions:
- condition: nonempty
  status: lean
  lean: instance
- condition: nontrivial
  status: lean
  lean: instance
---
## Definition

Assume [club guessing with cofinal intersections](../../axioms/club-guessing-star.md) ($\clubsuit^*$). Let $\omega_1$ be the first uncountable ordinal. A subset of $\omega_1$ is *closed unbounded* (or *club*) if it is unbounded in $\omega_1$ and contains the supremum of every nonempty bounded subset; a subset of $\omega_1$ is *stationary* if it meets every club. Partition $\omega_1$ into countably many stationary subsets $S_n$ ($n \in \mathbb{N}$), and define the *level* $\ell(\alpha) = n$ for $\alpha \in S_n$. By club guessing, fix for each nonzero limit ordinal $\alpha < \omega_1$ a strictly increasing sequence $R_\alpha = (r_\alpha(j))_{j \in \mathbb{N}}$ cofinal in $\alpha$ (the *ladder* at $\alpha$) such that for every uncountable $A \subseteq \omega_1$, the set of nonzero limit ordinals $\alpha$ for which $A \cap R_\alpha$ is cofinal in $\alpha$ contains a club.

Let $\overline{L}$ be the [long ray](../long-ray/index.md) with least point $0$, and let $L = \overline{L} \setminus \{0\}$ be the [open long ray](../open-long-ray/index.md). For each $\alpha < \omega_1$, let $c_\alpha \in \overline{L}$ be the point with ordinal coordinate $\alpha$ and real coordinate $0$ (so $c_0 = 0$ and $c_\alpha \in L$ for $\alpha > 0$). The underlying set of the space is the disjoint union of the *open long strip* $L \times (0, 1)$ and a half-open interval at each positive countable ordinal:
$$
X = \bigl(L \times (0, 1)\bigr) \sqcup \bigl((\omega_1 \setminus \{0\}) \times [0, 1)\bigr).
$$
For each $0 < \alpha < \omega_1$, write $I_\alpha = \{\alpha\} \times [0, 1)$ for the *attached interval* at $\alpha$ and $o_\alpha = (\alpha, 0)$ for its *origin*. To keep track of how the attached intervals sit above the top edge of the open long strip, define the projection $\pi = (\pi_1, \pi_2) : X \to \overline{L} \times (0, 1]$ by
$$
\pi(x, t) = (x, t) \quad \text{on } L \times (0, 1), \qquad \pi(\alpha, s) = (c_\alpha, 1) \quad \text{on } I_\alpha.
$$

The topology on $X$ is built by transfinite recursion on the increasing subsets
$$
X_\alpha = \bigl((0, c_{\alpha+1}) \times (0, 1)\bigr) \sqcup \bigcup_{0 < \beta \le \alpha} I_\beta \qquad (\alpha < \omega_1).
$$
Each stage $X_\alpha$ is endowed with a topology homeomorphic to $\mathbb{R}^2$ satisfying the following inductive properties:
- every earlier stage $X_\beta$ ($\beta < \alpha$) is an open subspace of $X_\alpha$, and the bounded strip $(0, c_{\alpha+1}) \times (0, 1)$ is an open dense subspace of $X_\alpha$ with its product topology;
- $\pi|_{X_\alpha}$ is continuous;
- the set of origins $\{o_\beta : 0 < \beta \le \alpha\}$ is closed in $X_\alpha$, and every $o_\beta$ has an open neighbourhood in $X_\alpha$ whose only other origins have level strictly less than $\ell(\beta)$;
- for each $0 < \beta \le \alpha$, the vertical segment $V_\beta = \{c_\beta\} \times (0, 1)$ in the open long strip converges to $o_\beta$ as $t \to 1$, and $I_\beta$ admits an open planar neighbourhood coming from the slit attachment below;
- for every nonzero limit ordinal $\beta \le \alpha$, every compact $K \subseteq [0, 1)$, and every neighbourhood $W$ of $o_\beta$, the sets $\{\gamma\} \times K$ lie in $W$ for all sufficiently large $j$ such that $\gamma = r_\beta(j + 1)$ (which is positive because $R_\beta$ is strictly increasing) satisfies $\ell(\gamma) + 1 = \ell(\beta)$.

At stage $\alpha = 0$, give $X_0 = (0, c_1) \times (0, 1)$ the product topology, which is homeomorphic to $\mathbb{R}^2$. At a positive stage $\alpha > 0$, first form
$$
Y_\alpha = \bigl((0, c_{\alpha+1}) \times (0, 1)\bigr) \sqcup \bigcup_{0 < \beta < \alpha} I_\beta,
$$
where a subset of $Y_\alpha$ is open if and only if its intersections with the bounded strip $(0, c_{\alpha+1}) \times (0, 1)$ and with every earlier stage $X_\beta$ ($\beta < \alpha$) are open. Extending the plane charts of earlier stages across their unused right-hand strip collars produces an increasing countable open cover of $Y_\alpha$ by spaces homeomorphic to $\mathbb{R}^2$, so [Brown's monotone union theorem](../../theorems/brown-monotone-union.md) gives a homeomorphism $Y_\alpha \cong \mathbb{R}^2$.

To attach $I_\alpha$ to $Y_\alpha$, we select an open neighbourhood $U \subseteq Y_\alpha$ homeomorphic to $\mathbb{R}^2$ containing the *central vertical line* $V_\alpha = \{c_\alpha\} \times (0, 1)$:
- If $\alpha$ is a successor ordinal, take $U = (0, c_{\alpha+1}) \times (0, 1)$ to be the bounded strip itself.
- If $\alpha$ is a limit ordinal, consider those *active ladder intervals* $I_{r_\alpha(j+1)}$ satisfying $\ell(r_\alpha(j + 1)) + 1 = \ell(\alpha)$. Using the open planar neighbourhoods of these earlier attached intervals, choose compact neighbourhoods of successively longer compact initial segments of the active ladder intervals, each having compact clopen intersection with the set of earlier origins, contained in pairwise disjoint open bands in $Y_\alpha$ whose $\pi$-images converge to $(c_\alpha, 1)$ and disjoint from every earlier origin of level at least $\ell(\alpha)$. A homeomorphism of $Y_\alpha$ supported inside these disjoint bands moves the chosen compact neighbourhoods into the bounded strip $(0, c_{\alpha+1}) \times (0, 1)$ while fixing $V_\alpha$ and every earlier origin outside those neighbourhoods; let $U \subseteq Y_\alpha$ be the inverse image of the bounded strip under this homeomorphism.

Give $U$ real coordinates $(x, y) \in \mathbb{R}^2$ transported from the bounded strip so that the central vertical line $V_\alpha$ corresponds to $\{0\} \times \mathbb{R}$, with $y \to +\infty$ as the strip height $t \to 1$. Choose a continuous function $c : \mathbb{R} \to [0, \infty)$ vanishing only at $0$: take $c(x) = |x|$ at a successor stage, and at a limit stage choose $c$ sufficiently small on the moved compact neighbourhoods that their images under the slit-opening map
$$
g(x, y) = \left(x, \min\left\{y, \frac{y}{1 + \max\{y, 0\}} + c(x)\max\{y, 0\}^2\right\}\right)
$$
eventually lie in every neighbourhood of $(0, 1)$. In these coordinates, $g$ maps $\mathbb{R}^2$ homeomorphically onto $\mathbb{R}^2 \setminus (\{0\} \times [1, \infty))$. Transporting $g$ to $U$ and extending by the identity on $Y_\alpha \setminus U$ embeds $Y_\alpha$ onto the complement of the ray $\{0\} \times [1, \infty)$ in $U \subseteq Y_\alpha$. Mapping the new interval $I_\alpha$ onto this omitted ray by $(\alpha, s) \mapsto (0, 1 + s/(1 - s))$ yields a bijection $X_\alpha = Y_\alpha \sqcup I_\alpha \to Y_\alpha$; give $X_\alpha$ the topology transported by this bijection. Since $Y_\alpha \cong \mathbb{R}^2$, this gives $X_\alpha \cong \mathbb{R}^2$ and preserves each earlier stage as an open subspace together with all inductive properties.

Finally, give $X$ the coherent topology in which a subset of $X$ is open if and only if its intersection with $X_\alpha$ is open in $X_\alpha$ for every $\alpha < \omega_1$. This is **Good's Dowker manifold**.

## Description

Under $\clubsuit^*$, Good's Dowker manifold is a [Hausdorff](t2.md), [normal](normal.md) space that is [not countably metacompact](countably-metacompact.md), and therefore not countably paracompact since [countably paracompact spaces are countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md). Every point lies in an open stage homeomorphic to $\mathbb{R}^2$, making the space [injectively path connected](injectively-path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md), yet it is [not completely normal](completely-normal.md).

The manifold has [dimension two](results/dimension.md). Every continuous map
to a Hausdorff space with a [$G_\delta$ diagonal](../../properties/gdelta-diagonal.md) [factors through an open copy of the plane](results/plane-factorization.md).
The surface is [weakly contractible](weakly-contractible.md) and
[fails to be contractible](contractible.md). Every countable family of
self-homeomorphisms has [common fixed points](results/common-fixed-origins.md),
although there is a [continuous self-map with no fixed point](fixed-point-property.md).
