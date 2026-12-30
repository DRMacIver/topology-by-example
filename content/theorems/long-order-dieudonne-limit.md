---
name: Convergence at the upper end in a Dieudonné complete space
kind: general
concerns: {properties: [linearly-orderable, dieudonne-complete]}
status: lean
lean: TopologyByExample.ChartGood.long_limit
---
## Statement

Let $L$ be a nonempty linear order with the
[order topology](../properties/linearly-orderable.md) in which each
nonempty set bounded above has a supremum and every countable set is
bounded above. If $X$ is
[Dieudonné complete](../properties/dieudonne-complete.md), every
continuous map $f:L\to X$ has a limit along the final segments of $L$.

## Proof

Fix a compatible complete uniformity on $X$. For any open entourage
$U$ the inverse image $(f\times f)^{-1}(U)$ is open and contains
the diagonal. It contains a [final square](long-order-final-square.md),
so $(f(x),f(y))\in U$ for all $x,y$ in some final segment of $L$.
Since open entourages form a base, the net $(f(x))_{x\in L}$ is Cauchy.
Completeness gives a limit. $\blacksquare$
