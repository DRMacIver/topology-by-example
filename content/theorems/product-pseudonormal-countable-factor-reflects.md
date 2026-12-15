---
name: A product reflects pseudonormality to a factor when the other factor is countable and nonempty
kind: transfer
operator: product
clauses:
  - [~result.pseudonormal, ~arg2.countable, arg1.pseudonormal]
  - [~result.pseudonormal, ~arg1.countable, arg2.pseudonormal]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.SatX1.pseudonormal_of_prod_left_of_countable
lean_proof: "⟨fun _ _ ↦ TopologyByExample.SatX1.pseudonormal_of_prod_left_of_countable (X := X) (Y := Y), fun _ _ ↦ TopologyByExample.SatX1.pseudonormal_of_prod_right_of_countable (X := X) (Y := Y)⟩"
---
## Statement

If $X$ and $Y$ are nonempty, $Y$ is countable and $X \times Y$ is [pseudonormal](../properties/pseudonormal.md), then $X$ is pseudonormal. Likewise with the factors exchanged.

## Proof

Let $s$ and $t$ be disjoint closed subsets of $X$ with $s$ countable. Then $s \times Y$ and $t \times Y$ are disjoint closed subsets of $X \times Y$, and $s \times Y$ is countable because $Y$ is. By pseudonormality of $X \times Y$ they have disjoint open neighbourhoods $U$ and $V$. Choose $y_0 \in Y$ and let $e(x) = (x, y_0)$. Then $e^{-1}(U)$ and $e^{-1}(V)$ are disjoint open sets in $X$, and they contain $s$ and $t$ respectively. $\blacksquare$
