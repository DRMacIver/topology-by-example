---
name: Continuous maps between pointed cocountable coarsenings
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [sequential, unique-sequential-limits, gdelta-points]
status: lean
lean: TopologyByExample.CocountableAt.continuous_between_iff
---
## Statement

Let $X,Y$ be [sequential](../properties/sequential.md), with
[unique sequential limits](../properties/unique-sequential-limits.md)
and [$G_\delta$ points](../properties/gdelta-points.md) in $Y$.
A function $f\colon X\to Y$ is continuous between the
[cocountable coarsenings](../operators/cocountable-coarsening.md)
at $p\in X$ and $q\in Y$ if and only if it is originally continuous
and satisfies the applicable condition below.

* If $f(p)=q$, each fibre over $y\ne q$ is countable.
* If $f(p)\ne q$, then $f$ equals $f(p)$ outside a countable set.

## Proof

*Necessity.* Suppose $f$ is continuous between the coarsenings. Precompose
with the continuous identity from $X$. The coarsening of $Y$
[preserves sequences and limits](cocountable-coarsening-sequential-input.md),
so $f$ is originally continuous by sequentiality of $X$.

The space $Y$ is $T_1$ by uniqueness of limits for constant
sequences. If $f(p)=q$, pull back the open complement of each
$y\ne q$. Its inverse image contains $p$ and must have countable
complement. Otherwise write $\{f(p)\}$ as the intersection of a
sequence of open sets, deleting $q$ from each. These sets are
open in the coarsening. Their inverse images have countable
complements, hence so does the intersection.

*Sufficiency.* The inverse image of any retained open set is originally
open. If it contains $p$ and $f(p)=q$, its complement is a countable
union of countable fibres. If it contains $p$ and $f(p)\ne q$,
its complement lies inside the exceptional set. $\blacksquare$
