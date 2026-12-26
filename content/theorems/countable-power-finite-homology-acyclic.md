---
name: A nonempty countable power with finitely generated total homology is acyclic
kind: transfer
operator: countable-power
clauses:
  - [~result.finitely-generated-homology, arg1.empty-space-property, result.acyclic]
lean_proof: "TopologyByExample.ProductDomination.empty_or_power_acyclic (J := ℕ)"
status: lean
lean: TopologyByExample.ProductDomination.empty_or_power_acyclic
---
## Statement

If $X$ is nonempty and the [countable power](../operators/countable-power.md)
$P=X^{\mathbb N}$ has [finitely generated total homology](../properties/finitely-generated-homology.md),
then $P$ is [acyclic](../properties/acyclic.md).

## Proof

The degree-zero group is free on the path components, so $P$ has
only finitely many path components. Separating odd and even coordinates
gives $P\cong P\times P$, hence $P$ is
[path connected](product-domination-components.md). Every positive
integral homology group vanishes by the
[infinite power theorem](infinite-power-homology.md). $\blacksquare$
