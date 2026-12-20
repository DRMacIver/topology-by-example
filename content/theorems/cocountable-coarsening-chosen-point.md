---
name: The distinguished point of a cocountable coarsening
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [compact, metrizable, countable, first-countable]
status: lean
lean: TopologyByExample.CocountableAt.firstCountable_iff
---
## Statement

Let $X$ be an uncountable [compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) space. In the
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}_p(X)$ at $p$, a point $x$ has a
[countable neighbourhood base](../properties/first-countable.md)
if and only if $x\ne p$.

## Proof

*Away from $p$.* At $x\ne p$, take a countable open neighbourhood
base in $X$ and remove $p$ from each member. The resulting sets
are open in the coarsening and still form a neighbourhood base.

*At $p$.* Every neighbourhood of $p$ in the coarsening has countable
complement. If $p$ had a countable neighbourhood base, the intersection
of its members would be $\{p\}$, since each $X\setminus\{x\}$ for
$x\ne p$ is open in the coarsening. Then $X\setminus\{p\}$ would
be a countable union of countable sets. $\blacksquare$
