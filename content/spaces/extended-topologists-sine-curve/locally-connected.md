---
value: false
status: lean
lean: TopologyByExample.ExtendedTopologistsSineCurve.not_locallyConnectedSpace
---
We show that the origin $p = (0, 0)$ has no connected neighbourhood contained in the
neighbourhood
$$U = \{(x, y) \in T : x < 1/2,\ |y| < 1/2\}$$
of $p$. Then $p$ has no neighbourhood base of connected sets, so $T$ is not
[locally connected](../../properties/locally-connected.md).

The points of $H$ have height $1$ and those of $L$ have first coordinate $0$, so every point
$(x, y)$ of $U$ with $x > 0$ lies on $G$, and $y = \sin(1/x)$. Suppose that $V \subseteq U$ is
a connected neighbourhood of $p$, and choose $\varepsilon > 0$ such that every point of $T$
within distance $\varepsilon$ of $p$ lies in $V$. Choose an integer $n > 1/\varepsilon$ and let
$x_0 = 1/(n\pi)$. Then $0 < x_0 < \varepsilon$ and $\sin(1/x_0) = 0$, so $(x_0, 0)$ is a point
of $G$ within distance $\varepsilon$ of $p$, and it lies in $V$.

The projection $(x, y) \mapsto x$ is continuous, so it maps $V$ onto a connected subset of
$\mathbb{R}$, which contains $0$ and $x_0$ and hence the whole interval $[0, x_0]$. Choose an
integer $m > 1/x_0$ and let $x_1 = 1/(\pi/2 + 2m\pi)$. Then $0 < x_1 < x_0$ and
$\sin(1/x_1) = 1$. So $V$ contains a point $(x_1, y)$; it lies in $U$ and $x_1 > 0$, so
$y = \sin(1/x_1) = 1$, contradicting $|y| < 1/2$. $\blacksquare$
