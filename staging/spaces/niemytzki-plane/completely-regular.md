---
value: true
status: lean
lean: TopologyByExample.Niemytzki.completelyRegularSpace
references:
  - {source: willard, locator: "14.11(a)"}
---
Let $p \in N$ and let $U$ be an open set containing $p$. We find a continuous function
$f : N \to [0, 1]$ with $f(p) = 0$ and $f = 1$ on $N \setminus U$.

*Case $p \in H$.* The set $U$ contains the points of $N$ at Euclidean distance less than $\varepsilon$
from $p$, for some $\varepsilon > 0$. Let $f(q) = \min(1, |q - p| / \varepsilon)$, where $|q - p|$ is
the Euclidean distance. It is continuous on $N$, since it is continuous in the Euclidean topology
and [the topology of $N$ is finer than the Euclidean one](results/finer-than-euclidean.md). It
vanishes at $p$ and equals $1$ off $U$.

*Case $p = (x, 0)$.* There is an $r > 0$ with $\{p\} \cup D_r(x) \subseteq U$. For
$q = (a, b) \in H$ let
$$\rho(q) = \frac{(a - x)^2 + b^2}{2b},$$
the radius of the circle tangent to $L$ at $p$ that passes through $q$; then $q \in D_s(x)$ if and
only if $\rho(q) < s$. Define $f(p) = 0$, $f(q) = \min(1, \rho(q)/r)$ for $q \in H$, and $f(q) = 1$
for $q \in L \setminus \{p\}$. Then $f(p) = 0$, and $f = 1$ off $\{p\} \cup D_r(x)$, so off $U$. We
show that $f$ is continuous at every point.

- *At a point of $H$.* The function $\rho$ is continuous on $H$ in the Euclidean topology, and $H$
  [is an open subspace of $N$ carrying its Euclidean topology](results/open-half-plane-euclidean.md),
  so $f$ is continuous at each point of $H$.
- *At $p$.* Let $\varepsilon > 0$. On $D_{\varepsilon r}(x)$ we have $\rho < \varepsilon r$, so
  $0 \le f < \varepsilon$; and $f(p) = 0$. So $f$ maps the neighbourhood
  $\{p\} \cup D_{\varepsilon r}(x)$ of $p$ into $[0, \varepsilon)$.
- *At a point $(y, 0)$ with $y \ne x$.* Let $d = |y - x| > 0$ and
  $s = \min(d/4, d^2/(16r))$. We show that $D_s(y)$ and $D_r(x)$ are disjoint; then $f = 1$ on the
  neighbourhood $\{(y, 0)\} \cup D_s(y)$ of $(y, 0)$. Let $(a, b) \in D_s(y)$. From
  $(a - y)^2 + b^2 < 2sb$ we get $b < 2s$ and $(a - y)^2 < 2sb < 4s^2$, so $|a - y| < 2s \le d/2$
  and $|a - x| \ge d - |a - y| > d/2$. If $(a, b)$ were in $D_r(x)$, then
  $(a - x)^2 < 2rb < 4rs \le d^2/4$, contradicting $|a - x| > d/2$.

So $f$ is continuous, and $N$ is completely regular. $\blacksquare$

The function $f$ is the classical one: its level sets in $D_r(x)$ are the circles tangent to the
axis at $p$.
