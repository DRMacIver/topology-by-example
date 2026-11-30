---
value: true
status: lean
lean: TopologyByExample.HawaiianEarring.instLocallyPathConnectedSpace
---
We show that every neighbourhood $N$ of a point $p \in E$ contains a path connected neighbourhood
of $p$. Distances in the plane are measured with the metric
$d((x, y), (x', y')) = \max(|x - x'|, |y - y'|)$, which induces the usual topology.

*Case $p = o$.* Choose $\varepsilon > 0$ such that $N$ contains every point of $E$ within distance
$\varepsilon$ of $o$, and let $\delta = \min(\varepsilon, \varepsilon^2/2)$. The set
$V = \{(x, y) \in E : x < \delta\}$ is open in $E$ and contains $o$. It lies in $N$: a point
$(x, y) \in V$ lies on some $C_n$, so $0 \le x < \delta \le \varepsilon$ and
$y^2 = 2 r_n x - x^2 \le 2x < 2\delta \le \varepsilon^2$, using $r_n \le 1$; so $|x| < \varepsilon$
and $|y| < \varepsilon$. And $V$ is path connected: a point $(a, b) \in V$ on $C_n$ is joined to $o$
by the path $\gamma$ of the [proof of path connectedness](path-connected.md), whose points
$\gamma(x)$ have first coordinate $x \le a < \delta$, so it stays in $V$. Any two points of $V$
are therefore joined through $o$.

*Case $p \ne o$.* Let $\iota(x, y) = (x, y)/(x^2 + y^2)$ be inversion in the unit circle; it is
continuous on the plane without $o$ and $\iota(\iota(q)) = q$ for $q \ne o$. Let $p \in C_n$ and
$w = \iota(p)$. By the result that
[inversion carries $C_n$ without $o$ into the line $x = (n + 1)/2$](results/inversion.md),
$w = ((n + 1)/2, w_2)$. For $y \in \mathbb{R}$ let $\lambda(y) = \iota((n + 1)/2, y)$. Then
$\lambda$ is continuous, and $\lambda(y) \in C_n$: with $a = (n + 1)/2$ and $D = a^2 + y^2$, the
point $\lambda(y) = (a/D, y/D)$ satisfies
$$\Bigl(\frac{a}{D}\Bigr)^2 + \Bigl(\frac{y}{D}\Bigr)^2 = \frac{1}{D} = 2 r_n \cdot \frac{a}{D},$$
since $2 r_n a = 1$. Also $\lambda(w_2) = \iota(w) = p$. By continuity of $\lambda$ there is
$\eta > 0$ such that $\lambda(y) \in N$ whenever $|y - w_2| < \eta$. Let
$$V = \lambda\bigl((w_2 - \eta, w_2 + \eta)\bigr) \subseteq E \cap N.$$
It is path connected, as a continuous image of an interval. It is a neighbourhood of $p$ in $E$:
let $W$ be the set of points $q \ne o$ of the plane with $d(\iota(q), w) < \min(\eta, 1/4)$, an open
set containing $p$, since $\iota$ is continuous at $p$. Let $q \in E \cap W$, say $q \in C_m$. Then
$\iota(q) = ((m + 1)/2, z)$ for some $z$, again by the result on inversion, and
$|(m + 1)/2 - (n + 1)/2| < 1/4$ forces $m = n$, while $|z - w_2| < \eta$. So
$q = \iota(\iota(q)) = \lambda(z) \in V$. Hence $E \cap W \subseteq V$. $\blacksquare$
