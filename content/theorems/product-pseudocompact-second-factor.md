---
name: 'If a product is pseudocompact and its first factor is nonempty, its second factor is pseudocompact'
kind: transfer
operator: product
clauses:
  - [~result.pseudocompact, arg2.pseudocompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.pseudocompactSpace_of_prod_right
lean_proof: 'fun _ ↦ TopologyByExample.pseudocompactSpace_of_prod_right (X := X)'
---
## Statement

If $X \times Y$ is [pseudocompact](../properties/pseudocompact.md) and $X$ is nonempty, then $Y$ is pseudocompact.

## Proof

Let $f$ be a continuous real function on $Y$, and let $\pi : X \times Y \to Y$ be the projection. Then $f \circ \pi$ is continuous on $X \times Y$, so it is bounded. Since $X$ is nonempty, $\pi$ is surjective, so $f$ has the same values as $f \circ \pi$ and is bounded. $\blacksquare$

The condition is needed: if $X$ is empty, then $X \times Y$ is empty, and so pseudocompact, whatever $Y$ is.
