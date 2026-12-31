---
name: 'Fréchet selection from $\alpha_4$ in a countable power of a Noetherian space'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.no-infinite-discrete-subspace, ~arg1.countable-tightness, ~result.alpha-4, arg1.frechet-urysohn]
  - [~arg1.noetherian, ~arg1.countable-tightness, ~result.alpha-4, result.strongly-frechet-urysohn]
status: lean
lean: TopologyByExample.Alpha.Joint.strong_power
lean_proof: >-
  ⟨fun _ _ h ↦ TopologyByExample.Alpha.Joint.frechet_power_of_no_infinite_discrete h,
  fun _ _ h ↦ TopologyByExample.Alpha.Joint.strong_power h⟩
---
## Statement

Suppose $X$ has [countable tightness](../properties/countable-tightness.md)
and its [countable power](../operators/countable-power.md) has
[$\alpha_4$](../properties/alpha-4.md).

* If $X$ has [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md),
  then $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).
* If $X$ is [Noetherian](../properties/noetherian.md), then
  $X^{\mathbb N}$ is
  [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

For the first assertion suppose $x\in\overline A$. Take a countable
$S\subseteq A$ with $x\in\overline S$. Apply the
[finite sequence theorem](countable-power-alpha-4-finite-discrete-limits.md)
to $S$. One of the resulting sequences converges to $x$.

Now suppose $X$ is Noetherian. Each finite power is
[Noetherian](product-noetherian.md) and thus has
[no infinite discrete subspace](noetherian-implies-no-infinite-discrete-subspace.md).
Also, every subset of $X$ is compact, giving local compactness and
hence [core-compactness](locally-compact-implies-core-compact.md).
The [product theorem for countable tightness](product-countable-tightness-compact-conditions.md)
therefore gives countable tightness in each finite power.

For $n\geq 1$, the countable power of $X^n$ is homeomorphic to
$X^{\mathbb N}$ by reindexing. Apply the first assertion to $X^n$.
The empty product is a singleton, so all finite subproducts are
Fréchet–Urysohn. The
[finite subproduct test](countable-product-alpha-4-frechet.md)
now gives strong Fréchet–Urysohn selection in $X^{\mathbb N}$.
$\blacksquare$
