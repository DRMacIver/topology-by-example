---
name: The colouring at $l$ is locally constant
status: lean
lean: TopologyByExample.VaughanSpace.exists_colour_eq
order: 1
---
## Statement

Let $l$ be a countable ordinal and $x$ a point of rank at most $l$. Then $x$ has a basic
neighbourhood all of whose points have the same colour at $l$ as $x$.

## Proof

We go through the kinds of point.

*$x = (\alpha, i)$ with $\alpha$ not a limit.* The basic neighbourhood $\{x\}$ will do.

*$x = (\alpha, i)$ with $\alpha$ a limit.* Its colour at $l$ is $H$. Since $\alpha \le l$,
by part 1 of the result on the
[coherent sequence](../../omega-one/results/coherent-sequence.md) only finitely many
$\gamma < \alpha$ have $e_l(\gamma) \le i$. They have an upper bound $\beta < \alpha$ (take
$\beta = 0$ if there are none), since $\alpha$ is a limit. For $\beta < \delta < \alpha$ we
have $i < e_l(\delta)$, so $(\delta, i)$ has colour $H$ at $l$. So every point of the basic
neighbourhood $\{(\delta, i) : \beta < \delta \le \alpha\}$ has colour $H$.

*$x = t_\alpha$.* Take the basic neighbourhood $\{t_\alpha\} \cup \{(\alpha, j) : j \ge e_l(\alpha)\}$.
If $t_\alpha \in K$, each $(\alpha, j)$ with $j \ge e_l(\alpha)$ has colour $K$ at $l$, like
$t_\alpha$. If $t_\alpha \in H$, every $(\alpha, j)$ has colour $H$, like $t_\alpha$.

*$x = h_\mu$ or $x = k_\mu$ with $\mu = l$.* Every point of a basic neighbourhood
$W(\beta, n)$ of $x$ has, by its definition, the colour of $x$ at $\mu$.

*$x = h_\mu$ or $x = k_\mu$ with $\mu < l$.* By part 2 of the result on the coherent
sequence only finitely many $\gamma < \mu$ have $e_l(\gamma) \ne e_\mu(\gamma)$; let
$\beta < \mu$ be an upper bound of them. Every point $y$ of $W(\beta, 0)$ has the colour of
$x$ at $\mu$, and we show that its colour at $l$ is the same. If $y = (\delta, j)$ with
$\delta < \mu$, then $\beta < \delta$, so $e_l(\delta) = e_\mu(\delta)$ and the colours of $y$
at $l$ and at $\mu$ agree. If $y = (\mu, j)$, its colour is $H$ at both, $\mu$ being a limit.
The colour of a point of $H$ or $K$ does not depend on $l$. $\blacksquare$
