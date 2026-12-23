---
name: Disjoint sum
arity: 2
lean: "{arg1} ⊕ {arg2}"
exchange: "⟨Homeomorph.sumComm _ _⟩"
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

It also has each of the following separation properties exactly when both summands
have it: [T₀](../theorems/sum-t0.md), [R₀](../theorems/sum-r0.md),
[T₁](../theorems/sum-t1.md), [Urysohn](../theorems/sum-urysohn.md),
[regular](../theorems/sum-regular.md),
[completely regular](../theorems/sum-completely-regular.md),
[normal](../theorems/sum-normal.md),
[completely normal](../theorems/sum-completely-normal.md) and
[perfectly normal](../theorems/sum-perfectly-normal.md).

The same holds for local connectedness, local path connectedness and the
disconnectedness properties. A sum is
[locally connected](../theorems/sum-locally-connected.md),
[locally path connected](../theorems/sum-locally-path-connected.md),
[totally disconnected](../theorems/sum-totally-disconnected.md),
[totally separated](../theorems/sum-totally-separated.md) or
[zero-dimensional](../theorems/sum-zero-dimensional.md) exactly when both summands are.
A sum of two nonempty spaces, on the other hand, is
[never connected](../theorems/sum-not-connected.md) and
[never path connected](../theorems/sum-not-path-connected.md), since each summand is a
nonempty proper clopen subset. So sums do not build connected spaces out of nonempty
pieces; [products](product.md) do.
