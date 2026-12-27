---
value: true
status: lean
lean: instance
---
Let $f$ be a continuous real function on the fan. It is constant on
each cell, since [any two nonempty open sets in a cell meet](t2.md)
and distinct reals have disjoint neighbourhoods.

For each $\varepsilon>0$ the cell values at all sufficiently high
levels lie within $\varepsilon$ of $f(p)$. Otherwise, at infinitely
many levels $n$ choose a cell $Z_{n,g(n)}$ whose value differs from
$f(p)$ by at least $\varepsilon$, completing $g$ arbitrarily on the
remaining levels. This contradicts continuity along $C_g$. Taking
$\varepsilon=1$ leaves only finitely many cell values to bound
separately. $\blacksquare$
