---
value: false
status: lean
lean: TopologyByExample.TopologistsSineCurve.not_weaklyLocallyCompactSpace
---
We show that the origin $p$ has no compact neighbourhood. Suppose that $K \subseteq S$ is
compact and is a neighbourhood of $p$, and choose $\varepsilon > 0$ such that every point of $S$
within distance $\varepsilon$ of $p$ lies in $K$. Let $c = \min(\varepsilon / 2, 1/2)$, so
$0 < c < \varepsilon$.

The point $(0, c)$ is a limit of points of $K$. Indeed, let $\delta > 0$, let
$r = \min(\delta, \varepsilon / 2)$, choose an integer $n \ge 1$ with $n > 1/r$, and let
$x = 1/(\arcsin c + 2n\pi)$. Since $\arcsin c \ge -\pi/2$, the denominator is at least
$2n\pi - \pi/2 > n$, so $0 < x < r$ and $x \le 1$; by periodicity $\sin(1/x) = c$. So $(x, c)$
lies in $G$. Its distance from $p$ is at most $x + c < \varepsilon / 2 + \varepsilon / 2$, so it
lies in $K$, and its distance from $(0, c)$ is $x < \delta$.

The set $K$ is compact, so it is compact as a subset of the plane, hence closed in the plane.
So $(0, c) \in K \subseteq S$. But the only point of $S$ with first coordinate $0$ is $p$, and
$c \ne 0$. This contradiction shows that $S$ is not
[weakly locally compact](../../properties/weakly-locally-compact.md). $\blacksquare$
