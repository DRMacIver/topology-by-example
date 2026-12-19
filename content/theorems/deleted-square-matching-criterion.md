---
name: Accumulation of isolated pairs characterises functional countability
kind: general
concerns:
  properties: [t2]
status: lean
lean: TopologyByExample.DeletedSquare.countable_range_iff
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) and suppose every
neighbourhood of $p\in X$ has countable complement. Let
$D\subseteq X\setminus\{p\}$ be a dense set of isolated points.

Every continuous real function on $\{(x,y)\in X^2:x\ne y\}$ has
countable range if and only if every uncountable family of pairs
$(x_i,y_i)$ in $D^2$ with $x_i\ne y_i$ and with each coordinate
injective has an accumulation point in $X^2$ off the diagonal.

## Proof

*Sufficiency.* Apply the [metrizable target theorem](deleted-square-metrizable-targets.md)
to the real line.

*Necessity.* A family witnessing failure of the
condition is locally finite in the deleted square. Each of its pairs
is an open singleton since both coordinates are isolated. This gives
a [continuous real function with uncountable range](locally-finite-open-singletons-real-image.md). $\blacksquare$
