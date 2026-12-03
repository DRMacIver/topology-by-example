---
name: Quadratic growth gives density zero
status: lean
lean: TopologyByExample.DuncanSpace.density_zero_of_quadratic
---
## Statement

If $x : \mathbb{N} \to \mathbb{N}$ satisfies $x_i \ge (i + 1)^2$ for every $i \in \mathbb{N}$,
then $x$ has asymptotic density $0$.

## Proof

If $x_i < m$, then $(i + 1)^2 \le x_i < m$, so $i + 1 \le \lfloor\sqrt{m}\rfloor$ and hence
$i < \lfloor\sqrt{m}\rfloor$. Thus at most $\lfloor\sqrt{m}\rfloor$ values strictly below $m$
appear in the sequence $x$, giving $N(m, x) \le \lfloor\sqrt{m}\rfloor \le \sqrt{m}$. For
$m > 0$,
$$0 \le \frac{N(m, x)}{m} \le \frac{1}{\sqrt{m}},$$
and $1/\sqrt{m} \to 0$ as $m \to \infty$. $\blacksquare$
