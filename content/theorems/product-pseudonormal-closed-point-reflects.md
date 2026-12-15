---
name: A product reflects pseudonormality to a factor when the other factor has a closed point
kind: transfer
operator: product
clauses:
  - [~result.pseudonormal, ~arg2.has-closed-point, arg1.pseudonormal]
  - [~result.pseudonormal, ~arg1.has-closed-point, arg2.pseudonormal]
status: lean
lean: TopologyByExample.SatX1.pseudonormal_of_prod_left
lean_proof: "⟨fun _ _ ↦ TopologyByExample.SatX1.pseudonormal_of_prod_left (X := X) (Y := Y), fun _ _ ↦ TopologyByExample.SatX1.pseudonormal_of_prod_right (X := X) (Y := Y)⟩"
---
## Statement

If $Y$ has a [closed point](../properties/has-closed-point.md) and $X \times Y$ is [pseudonormal](../properties/pseudonormal.md), then $X$ is pseudonormal. Likewise with the factors exchanged.

## Proof

Let $y_0$ be a closed point of $Y$. The set $X \times \{y_0\}$ is closed in $X \times Y$, and $x \mapsto (x, y_0)$ is a homeomorphism of $X$ onto it. A closed subspace of a pseudonormal space is pseudonormal: closed sets of the subspace are closed in the whole space, and a pair of disjoint open neighbourhoods in the whole space restricts to one in the subspace. $\blacksquare$
