---
name: The basic neighbourhoods are open and closed
status: lean
lean: TopologyByExample.VaughanSpace.isClopen_basic
order: 3
---
## Statement

Every basic neighbourhood of every point of $V$ is open and closed.

## Proof

Each is open, by the result that
[the basic neighbourhoods form a neighbourhood base](neighbourhood-base.md). Let $N$ be a
basic neighbourhood of $x$ and $y \notin N$; we find a basic neighbourhood of $y$ missing $N$.
Every point of $N$ has rank at most $\operatorname{rank} x$, and every point of a basic
neighbourhood of $y$ has rank at most $\operatorname{rank} y$.

*If $\operatorname{rank} y > \operatorname{rank} x$*, a basic neighbourhood of $y$ given by
$\beta = \operatorname{rank} x$ (or the single point $y$, or $\{t_\alpha\}$ together with a
tail of its column, all of rank $\operatorname{rank} y$) contains only points of rank above
$\operatorname{rank} x$.

Otherwise $\operatorname{rank} y \le \operatorname{rank} x$, and we go through the kinds of $x$.

*$x = (\alpha, i)$.* All points of $N$ have the form $(\delta, i)$. If $y$ is not of this form,
a basic neighbourhood of $y$ contains no such point: for $y = (\delta, j)$, $j \ne i$, every
basic neighbourhood lies in the row $\{(\varepsilon, j)\}$; for $y = t_\delta$, $h_\mu$ or $k_\mu$,
take the one given by $n = i + 1$. If $y = (\delta, i)$, then either $\alpha$ is a limit,
$N = \{(\varepsilon, i) : \beta < \varepsilon \le \alpha\}$ and $\delta \le \beta$, so every basic
neighbourhood of $y$ has ranks at most $\beta$; or $\alpha$ is not a limit, $N = \{x\}$ and
$\delta < \alpha$, so every basic neighbourhood of $y$ has ranks below $\alpha$.

*$x = t_\alpha$, $N = \{t_\alpha\} \cup \{(\alpha, j) : j \ge n\}$.* If $\operatorname{rank} y < \alpha$,
any basic neighbourhood of $y$ has ranks below $\alpha$. If $\operatorname{rank} y = \alpha$,
then $y = (\alpha, j)$ with $j < n$, and $\{y\}$ misses $N$.

*$x = h_\mu$ or $k_\mu$, $N = W(\beta, n)$.* If $\operatorname{rank} y \le \beta$, every basic
neighbourhood of $y$ has ranks at most $\beta$, and $N$ has none. If $\operatorname{rank} y > \beta$
and $y$ has a colour at $\mu$ different from that of $x$, then by the result that
[the colouring at $\mu$ is locally constant](colour-locally-constant.md), $y$ has a basic
neighbourhood whose points all have the colour of $y$, so it misses $N$. If
$\operatorname{rank} y > \beta$ and $y$ has the colour of $x$, then since $y \notin N$ it is a
point $(\delta, j)$ with $j < n$, and every basic neighbourhood of $y$ lies in the row
$\{(\varepsilon, j)\}$, which misses $N$. $\blacksquare$
