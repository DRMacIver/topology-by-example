---
name: Maps moving only isolated points in spaces with a small diagonal
kind: general
concerns: {properties: [small-diagonal, countable-extent]}
status: lean
lean: TopologyByExample.SmallDiagonal.countable_moved
---
## Statement

Let $X$ have [countable extent](../properties/countable-extent.md)
and a [small diagonal](../properties/small-diagonal.md).
If a continuous map $f:X\to X$ fixes every nonisolated point,
then $\{x:f(x)\ne x\}$ is countable.

## Proof

Otherwise the graph of $f$ over the moved points is an uncountable
set disjoint from the diagonal. Choose an uncountable subset $T$ of
this graph whose closure misses the diagonal. The first projection
of $T$ is uncountable, so has an accumulation point $x$ by countable
extent. This point is nonisolated, hence $f(x)=x$. Continuity of
$y\mapsto(y,f(y))$ now gives $(x,x)\in\overline T$, a contradiction.
$\blacksquare$
