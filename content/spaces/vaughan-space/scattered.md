---
value: true
status: lean
lean: TopologyByExample.VaughanSpace.instScatteredSpace
---
Every point $x$ has a basic neighbourhood $N_x$ all of whose points have rank at most
that of $x$: the set $\{(\alpha, i)\}$ for $x = (\alpha, i)$ with $\alpha$ not a limit;
$\{(\delta, i) : 0 < \delta \le \mu\}$ for $x = (\mu, i)$ with $\mu$ a limit;
$\{t_\alpha\} \cup \{(\alpha, j) : j \in \mathbb{N}\}$ for $x = t_\alpha$; and $W(0, 0)$
for $x = h_\mu$ or $x = k_\mu$. These are neighbourhoods, since
[the basic neighbourhoods of each point form a neighbourhood base at it](results/neighbourhood-base.md).

Let $S \subseteq V$ be nonempty, and let $\alpha$ be the least rank of a point of $S$.
A point of $S$ in $N_x$, for $x \in S$ of rank $\alpha$, then has rank exactly $\alpha$.

*If some $(\alpha, i)$ lies in $S$.* Every point of $N_{(\alpha, i)}$ of rank $\alpha$
is $(\alpha, i)$ itself, so $N_{(\alpha, i)} \cap S = \{(\alpha, i)\}$.

*Otherwise.* Let $x \in S$ have rank $\alpha$; it is $t_\alpha$, or $h_\alpha$ or
$k_\alpha$. The points of rank $\alpha$ in $N_x$ other than $x$ are points
$(\alpha, j)$, which are not in $S$, and, for $x = h_\alpha$ or $x = k_\alpha$, possibly
the other one of $h_\alpha$ and $k_\alpha$. But $k_\alpha$ has colour $K$ and so does not
lie in $N_{h_\alpha}$, and likewise $h_\alpha \notin N_{k_\alpha}$. So
$N_x \cap S = \{x\}$.

In both cases $S$ has a point isolated in it. $\blacksquare$
