---
name: Disjoint sum
arity: 2
lean: "{arg1} ⊕ {arg2}"
notation: '{arg1} \sqcup {arg2}'
---
## Definition

The **disjoint sum** (topological sum, coproduct) $X \sqcup Y$ of spaces $X$
and $Y$ is the disjoint union of their underlying sets, in which a set $W$ is
open exactly when $W \cap X$ is open in $X$ and $W \cap Y$ is open in $Y$.

Both $X$ and $Y$ are clopen in $X \sqcup Y$, and the subspace topology on each
is its original topology. Either summand may be empty: $X \sqcup \emptyset$ is
homeomorphic to $X$.

## Notes

A sum has each of the following properties exactly when both summands have it:
[first countable](../theorems/sum-first-countable.md),
[second countable](../theorems/sum-second-countable.md),
[separable](../theorems/sum-separable.md),
[Lindelöf](../theorems/sum-lindelof.md),
[metrizable](../theorems/sum-metrizable.md),
[Hausdorff](../theorems/sum-t2.md),
[compact](../theorems/sum-compact.md),
[σ-compact](../theorems/sum-sigma-compact.md),
[countably compact](../theorems/sum-countably-compact.md),
[sequentially compact](../theorems/sum-sequentially-compact.md) and
[weakly locally compact](../theorems/sum-weakly-locally-compact.md).
