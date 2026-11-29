---
name: Countable power
arity: 1
lean: "ℕ → {arg1}"
---
## Definition

The **countable power** $X^{\mathbb{N}}$ of a space $X$ is the set of sequences
$(x_n)_{n \in \mathbb{N}}$ in $X$ with the product topology: the coarsest
topology making every projection $\pi_n : X^{\mathbb{N}} \to X$,
$(x_k) \mapsto x_n$, continuous. Its base is the family of sets
$\prod_n U_n$ with each $U_n$ open in $X$ and $U_n = X$ for all but finitely
many $n$.

## Notes

If $X$ is [first countable](../theorems/countable-power-first-countable.md) or
[Hausdorff](../theorems/countable-power-t2.md), so is $X^{\mathbb{N}}$.
The space $X^{\mathbb{N}}$ is
[compact exactly when $X$ is](../theorems/countable-power-compact.md) and
[weakly locally compact exactly when $X$ is compact](../theorems/countable-power-weakly-locally-compact.md).
If $X$ is [ω-bounded](../theorems/countable-power-omega-bounded.md), so is
$X^{\mathbb{N}}$.
