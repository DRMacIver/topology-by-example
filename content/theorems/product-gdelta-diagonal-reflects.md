---
name: Products of nonempty spaces reflect a Gδ-diagonal
kind: transfer
operator: product
clauses:
  - [~result.gdelta-diagonal, arg1.gdelta-diagonal]
  - [~result.gdelta-diagonal, arg2.gdelta-diagonal]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.SatX1.gdeltaDiagonal_of_prod_left
lean_proof: "⟨fun h ↦ @TopologyByExample.SatX1.gdeltaDiagonal_of_prod_left X Y _ _ _ h, fun h ↦ @TopologyByExample.SatX1.gdeltaDiagonal_of_prod_right X Y _ _ _ h⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ has a [Gδ-diagonal](../properties/gdelta-diagonal.md), then $X$ and $Y$ have one too.

## Proof

Choose $y_0 \in Y$ and let $e : X \to X \times Y$, $e(x) = (x, y_0)$. The map $e \times e : X \times X \to (X \times Y) \times (X \times Y)$ is continuous, and since $e$ is injective the preimage of the diagonal of $X \times Y$ is the diagonal of $X$. A preimage of a $G_\delta$ set under a continuous map is $G_\delta$, so the diagonal of $X$ is $G_\delta$. The argument for $Y$ is the same. $\blacksquare$
