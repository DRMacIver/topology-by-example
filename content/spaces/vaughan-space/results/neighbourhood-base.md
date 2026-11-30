---
name: The basic neighbourhoods form a neighbourhood base
status: lean
lean: TopologyByExample.VaughanSpace.hasBasis_nhds
order: 2
---
## Statement

For every point $x$ of $V$, a set is a neighbourhood of $x$ if and only if it contains a
basic neighbourhood of $x$.

## Proof

Each point lies in each of its basic neighbourhoods, and any two basic neighbourhoods of a
point contain a third: those of $(\mu, i)$ shrink as $\beta$ grows, those of $t_\alpha$ as $n$
grows, and $W(\beta, n) \cap W(\beta', n') \supseteq W(\max(\beta, \beta'), \max(n, n'))$. So it
suffices to show that every basic neighbourhood $N$ of $x$ is open, that is, that every
$y \in N$ has a basic neighbourhood contained in $N$. Two observations are used. A basic
neighbourhood of $y$ given by $\beta < \operatorname{rank} y$ and $n$ (where these occur)
consists of points $z$ with $\beta < \operatorname{rank} z \le \operatorname{rank} y$. And if
$y$ is not of the form $(\delta, j)$ with $j < n$, then neither is any point of its basic
neighbourhood given by $n$ (or of any basic neighbourhood, when $y$ is a point $(\delta, j)$,
all of whose basic neighbourhoods lie in its own row $\{(\varepsilon, j)\}$).

*$x = (\alpha, i)$ with $\alpha$ not a limit.* Then $N = \{x\}$ and $y = x$.

*$x = (\mu, i)$ with $\mu$ a limit, $N = \{(\delta, i) : \beta < \delta \le \mu\}$.* Then
$y = (\delta, i)$ with $\beta < \delta \le \mu$. If $\delta$ is a limit,
$\{(\varepsilon, i) : \beta < \varepsilon \le \delta\} \subseteq N$; otherwise
$\{y\} \subseteq N$.

*$x = t_\alpha$.* Either $y = t_\alpha$, and $N$ is a basic neighbourhood of $y$, or $y$ is an
isolated point $(\alpha, j)$, and $\{y\} \subseteq N$.

*$x = h_\mu$ or $k_\mu$, $N = W(\beta, n)$.* Then $y$ has rank at most $\mu$, so by the result
that [the colouring at $\mu$ is locally constant](colour-locally-constant.md), $y$ has a
basic neighbourhood, given by some $\beta_0$ and $n_0$, on which the colour at $\mu$ is that
of $y$, which is that of $x$. Since $\beta < \operatorname{rank} y$, the basic neighbourhood
of $y$ given by $\max(\beta, \beta_0)$ and $\max(n, n_0)$ is contained in it, and by the two
observations its points $z$ satisfy $\beta < \operatorname{rank} z \le \mu$ and are not of
the form $(\delta, j)$ with $j < n$. So it is contained in $W(\beta, n)$. $\blacksquare$
