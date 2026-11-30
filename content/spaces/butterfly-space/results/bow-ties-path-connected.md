---
name: The bow-ties are path connected
status: lean
lean: TopologyByExample.Butterfly.isPathConnected_insert_wings
order: 4
---
## Statement

For all real numbers $x$ and $\varepsilon$, the set $\{(x, 0)\} \cup W_\varepsilon(x)$ is path
connected in $X$. Here $W_\varepsilon(x)$ is given by the same formula as for $\varepsilon > 0$; it
is empty when $\varepsilon \le 0$.

## Proof

We join $p = (x, 0)$ to each point $q = (a, b)$ of $B = \{p\} \cup W_\varepsilon(x)$ by a path in
$B$. If $q = p$, a constant path does it. Otherwise $q \in W_\varepsilon(x)$, so
$0 \le b < \varepsilon |a - x|$, which forces $a \ne x$, and in particular $\varepsilon > 0$. Let
$$\gamma(t) = (x + t(a - x),\ t^2 b), \qquad t \in [0, 1],$$
an arc of a parabola from $\gamma(0) = p$ to $\gamma(1) = q$.

*$\gamma$ stays in $B$.* For $0 < t \le 1$ we have $|t(a - x)| \le |a - x| < \varepsilon$ and
$t^2 b \le t b < t \varepsilon |a - x| = \varepsilon |t(a - x)|$ when $b > 0$, while
$0 < \varepsilon |t(a - x)|$ when $b = 0$. So $\gamma(t) \in W_\varepsilon(x)$.

*$\gamma$ is continuous.* If $b = 0$, then $\gamma$ runs along the axis, and it is continuous because
[the axis is a copy of the real line](axis-real-line.md). Let $b > 0$. At $t > 0$ the point
$\gamma(t)$ lies in $H$, which [is an open subspace with its Euclidean topology](open-half-plane-euclidean.md),
and $\gamma$ is continuous there in the Euclidean topology. At $t = 0$, let $\delta > 0$ and
$d = |a - x| > 0$. If $0 < t < \min(\delta/d, \delta d/b)$, then $|t(a - x)| = td < \delta$ and
$t^2 b < t \delta d = \delta |t(a - x)|$, so $\gamma(t) \in W_\delta(x)$. So $\gamma$ maps a
neighbourhood of $0$ in $[0, 1]$ into the bow-tie $B_\delta(x)$. $\blacksquare$

A straight segment would not do: the segment $t \mapsto (x + t(a - x), tb)$ with $a \ne x$ and $b > 0$ is
not continuous at $0$, since its points other than $(x, 0)$ lie outside $B_\delta(x)$ when
$\delta \le b/|a - x|$, as $tb < \delta t |a - x|$ then fails.
