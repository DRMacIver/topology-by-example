---
name: Continuous metric-valued maps are constant near the missing corner
status: lean
lean: TopologyByExample.DeletedOrdinalSquare.exists_forall_tail_eq
references:
- source: gillman-jerison
  locator: Problem 8L, p. 128
---
## Statement

If $Y$ is a metric space and $f:\Omega\to Y$ is continuous, there is a
countable ordinal $\alpha$ such that
$$f(x,y)=f(\alpha,\alpha)$$
whenever $(x,y)\in\Omega$ and $x,y\geq\alpha$.

## Proof

First fix $\varepsilon>0$. Suppose every quadrant
$[\alpha,\omega_1)\times[\alpha,\omega_1)$ contains points
$p_\alpha,q_\alpha$ whose images are at distance at least $\varepsilon$.
Choose a strictly increasing sequence $\alpha_n$ of countable ordinals,
starting at zero, with $\alpha_{n+1}$ larger than all coordinates of
$p_{\alpha_n}$ and $q_{\alpha_n}$. Its supremum $\lambda$ is countable.
Every coordinate of both sequences lies between $\alpha_n$ and
$\alpha_{n+1}$, so both sequences converge to $(\lambda,\lambda)$.
Continuity contradicts the lower bound $\varepsilon$ on their image distances.
Thus some interior quadrant has oscillation less than $\varepsilon$.

Apply this conclusion with $\varepsilon=1/(n+1)$ and take a countable ordinal
$\alpha$ bounding all resulting thresholds. Any two points of
$[\alpha,\omega_1)\times[\alpha,\omega_1)$ have images at distance less than
$1/(n+1)$ for every $n$, so their images are equal. In particular, their
common value is $f(\alpha,\alpha)$.

For fixed $x\geq\alpha$ below $\omega_1$, the points $(x,y)$ with
$y<\omega_1$ tend to $(x,\omega_1)$ as $y$ increases. Continuity gives
$f(x,\omega_1)=f(\alpha,\alpha)$. Holding the second coordinate fixed gives
the same conclusion on the right edge. These are all remaining points of
the deleted quadrant. $\blacksquare$
