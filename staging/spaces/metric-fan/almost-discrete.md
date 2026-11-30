---
value: true
status: lean
lean: TopologyByExample.MetricFan.instAlmostDiscreteSpace
---
We show that each $p_{m,n}$ is isolated and that $v$ is not.

*The vertex is not isolated.* The points $p_{m,1} = (1/m, 1/m)$ are distinct from
$v$ and converge to $v$ as $m \to \infty$.

*Each $p_{m,n}$ is isolated.* We show that every other point of $X$ is at distance
at least
$$\varepsilon = \frac{1}{m(m+1) \, n(n+1)}$$
from $p_{m,n}$, measuring distance by the larger of the differences of the
coordinates (which gives the Euclidean topology). For positive integers $a \ne b$,
$$\left| \frac{1}{a} - \frac{1}{b} \right| = \frac{|a - b|}{ab} \ge \frac{1}{a(a+1)}:$$
if $b > a$ this is $\frac{b - a}{b} \cdot \frac{1}{a} \ge \frac{1}{a+1} \cdot \frac{1}{a}$,
since $\frac{b-a}{b} = 1 - \frac{a}{b} \ge 1 - \frac{a}{a+1}$; if $b < a$ it is at
least $\frac{1}{ab} \ge \frac{1}{a \cdot a} \ge \frac{1}{a(a+1)}$.

- The vertex differs from $p_{m,n}$ by $1/m \ge \varepsilon$ in the first coordinate.
- A point $p_{k,l}$ with $k \ne m$ differs from it in the first coordinate by
  $\left|\frac{1}{m} - \frac{1}{k}\right| \ge \frac{1}{m(m+1)} \ge \varepsilon$.
- A point $p_{m,l}$ with $l \ne n$ differs from it in the second coordinate by
  $\frac{1}{m}\left|\frac{1}{n} - \frac{1}{l}\right| \ge \frac{1}{m \, n(n+1)} \ge \varepsilon$.

So the ball of radius $\varepsilon$ about $p_{m,n}$ meets $X$ only in $p_{m,n}$.
$\blacksquare$
