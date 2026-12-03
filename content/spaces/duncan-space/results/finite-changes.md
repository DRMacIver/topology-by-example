---
name: Finite changes preserve density
status: lean
lean: TopologyByExample.DuncanSpace.density_of_agree_above
---
## Statement

If two sequences $x, y : \mathbb{N} \to \mathbb{N}$ have the same set of values at or above
some $M \in \mathbb{N}$, and $x$ has asymptotic density $\delta$, then $y$ also has asymptotic
density $\delta$.

## Proof

Write $N(m, x) = \#\{k < m : k \in \{x_i : i \in \mathbb{N}\}\}$, and similarly for $y$.
Because the ranges of $x$ and $y$ agree on all integers at least $M$, they can differ only on
the $M$ integers $0, 1, \dots, M - 1$, so $|N(m, x) - N(m, y)| \le M$ for every $m$. For
$m > 0$,
$$\left|\frac{N(m, x)}{m} - \frac{N(m, y)}{m}\right| \le \frac{M}{m} \to 0$$
as $m \to \infty$. Since $N(m, x)/m \to \delta$, it follows that $N(m, y)/m \to \delta$.
$\blacksquare$
