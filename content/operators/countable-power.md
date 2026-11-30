---
name: Countable power
arity: 1
lean: "ℕ → {arg1}"
notation: '{arg1}^{\mathbb{N}}'
---
## Definition

The **countable power** $X^{\mathbb{N}}$ of a space $X$ is the set of sequences
$(x_n)_{n \in \mathbb{N}}$ in $X$ with the product topology: the coarsest
topology making every projection $\pi_n : X^{\mathbb{N}} \to X$,
$(x_k) \mapsto x_n$, continuous. Its base is the family of sets
$\prod_n U_n$ with each $U_n$ open in $X$ and $U_n = X$ for all but finitely
many $n$.

## Notes

The map $x \mapsto (x, x, \dots)$ sending a point to the constant sequence is
[an embedding of $X$ in $X^{\mathbb{N}}$](../theorems/countable-power-diagonal-embedding.md).

The space $X^{\mathbb{N}}$ has each of the following properties exactly when $X$
has it: [first countable](../theorems/countable-power-first-countable.md),
[second countable](../theorems/countable-power-second-countable.md),
[separable](../theorems/countable-power-separable.md),
[metrizable](../theorems/countable-power-metrizable.md),
[Hausdorff](../theorems/countable-power-t2.md),
[compact](../theorems/countable-power-compact.md) and
[sequentially compact](../theorems/countable-power-sequentially-compact.md).
It is [σ-compact exactly when $X$ is compact](../theorems/countable-power-sigma-compact.md),
and [weakly locally compact exactly when $X$ is compact](../theorems/countable-power-weakly-locally-compact.md).
If $X^{\mathbb{N}}$ is [Lindelöf](../theorems/countable-power-lindelof.md) or
[countably compact](../theorems/countable-power-countably-compact.md), so is $X$.
If $X$ is [ω-bounded](../theorems/countable-power-omega-bounded.md), so is
$X^{\mathbb{N}}$.

It is also [T₀](../theorems/countable-power-t0.md), [R₀](../theorems/countable-power-r0.md),
[T₁](../theorems/countable-power-t1.md), [Urysohn](../theorems/countable-power-urysohn.md),
[regular](../theorems/countable-power-regular.md) or
[completely regular](../theorems/countable-power-completely-regular.md) exactly when $X$
is. If $X^{\mathbb{N}}$ is [normal](../theorems/countable-power-normal.md),
[completely normal](../theorems/countable-power-completely-normal.md) or
[perfectly normal](../theorems/countable-power-perfectly-normal.md), so is $X$.

The space $X^{\mathbb{N}}$ is
[connected](../theorems/countable-power-connected.md),
[path connected](../theorems/countable-power-path-connected.md),
[totally disconnected](../theorems/countable-power-totally-disconnected.md),
[totally separated](../theorems/countable-power-totally-separated.md) or
[zero-dimensional](../theorems/countable-power-zero-dimensional.md) exactly when $X$ is.
It is [locally connected exactly when $X$ is locally connected and connected](../theorems/countable-power-locally-connected.md),
and [locally path connected exactly when $X$ is locally path connected and path connected](../theorems/countable-power-locally-path-connected.md).
