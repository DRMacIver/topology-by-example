---
name: A product with an indiscrete factor is quasi-sober if the other factor is
kind: transfer
operator: product
clauses:
  - [~arg2.indiscrete, ~arg1.quasi-sober, result.quasi-sober]
  - [~arg1.indiscrete, ~arg2.quasi-sober, result.quasi-sober]
status: lean
lean: TopologyByExample.SatX1.quasiSober_prod_of_indiscreteTopology
lean_proof: "⟨fun _ _ ↦ TopologyByExample.SatX1.quasiSober_prod_of_indiscreteTopology, fun _ _ ↦ TopologyByExample.SatX1.quasiSober_prod_of_indiscreteTopology_left⟩"
---
## Statement

If $Y$ is [indiscrete](../properties/indiscrete.md) and $X$ is [quasi-sober](../properties/quasi-sober.md), then $X \times Y$ is quasi-sober. Likewise with the factors exchanged.

## Proof

The closed sets of $X \times Y$ are the sets $F \times Y$ with $F$ closed in $X$. Let $S = F \times Y$ be irreducible and closed. It is nonempty, so $Y$ and $F$ are nonempty. The projection of $S$ to $X$ is $F$, and a continuous image of an irreducible set is irreducible, so $F$ is an irreducible closed subset of $X$. By quasi-sobriety $F = \overline{\{a\}}$ for some $a \in X$. Pick $y \in Y$. Every neighbourhood of a point $(x, y')$ contains a set $U \times Y$ with $U$ open in $X$ containing $x$, so $(x, y')$ lies in the closure of $\{(a, y)\}$ exactly when $x$ lies in the closure of $\{a\}$. Hence the closure of $\{(a, y)\}$ is $\overline{\{a\}} \times Y = S$, and $(a, y)$ is a generic point of $S$. $\blacksquare$
