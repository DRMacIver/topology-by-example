---
name: A countable power of Euler characteristic zero is empty
kind: transfer
operator: countable-power
clauses:
  - [~result.euler-characteristic-zero, arg1.empty-space-property]
lean_proof: "TopologyByExample.ProductDomination.empty_of_power_eulerZero (J := ℕ)"
status: lean
lean: TopologyByExample.ProductDomination.empty_of_power_eulerZero
---
## Statement

If the [countable power](../operators/countable-power.md) $P=X^{\mathbb N}$
has [Euler characteristic zero](../properties/euler-characteristic-zero.md),
then $X$ is empty.

## Proof

Suppose $X$ is nonempty. Finiteness of the zeroth Betti number gives
finitely many path components. Since $P$ is homeomorphic to its square
by separating odd and even coordinates, it is
[path connected](product-domination-components.md).
The [positive-degree groups](infinite-power-homology.md) over
$\mathbb Q$ vanish by finite dimensionality. Thus only degree zero
contributes and the alternating sum equals one. $\blacksquare$
