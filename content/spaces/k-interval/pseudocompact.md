---
value: true
status: lean
lean: TopologyByExample.KInterval.pseudocompactSpace
---
Let $f : I_K \to \mathbb{R}$ be continuous. We show that $f$ is continuous for the Euclidean topology of
$[-2, 2]$. Then its range is compact, and hence bounded.

*Points other than $0$.* The two topologies have the same neighbourhoods at such a point, so $f$ is continuous
there for the Euclidean topology.

*The point $0$.* Let $\varepsilon > 0$. By continuity in $I_K$ there is $\delta$ with $0 < \delta \le 2$ such that
$|f(z) - f(0)| < \varepsilon/2$ for every $z \notin K$ with $|z| < \delta$. Let $|y| < \delta$. If $y \notin K$,
then $|f(y) - f(0)| < \varepsilon$. If $y \in K$, then $f$ is continuous at $y$ for the Euclidean topology, and $K$
is countable, so there is $z \notin K$ close enough to $y$ that $|z| < \delta$ and
$|f(z) - f(y)| < \varepsilon/2$. Hence $|f(y) - f(0)| < \varepsilon$. $\blacksquare$
