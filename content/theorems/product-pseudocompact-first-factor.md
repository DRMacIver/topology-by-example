---
name: 'If a product is pseudocompact and its second factor is nonempty, its first factor is pseudocompact'
kind: transfer
operator: product
clauses:
  - [~result.pseudocompact, arg1.pseudocompact]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.pseudocompactSpace_of_prod_left
lean_proof: 'fun _ ↦ TopologyByExample.pseudocompactSpace_of_prod_left (Y := Y)'
---
## Statement

If $X \times Y$ is [pseudocompact](../properties/pseudocompact.md) and $Y$ is nonempty, then $X$ is pseudocompact.

## Proof

Let $f$ be a continuous real function on $X$, and let $\pi : X \times Y \to X$ be the projection. Then $f \circ \pi$ is continuous on $X \times Y$, so it is bounded. Since $Y$ is nonempty, $\pi$ is surjective, so $f$ has the same values as $f \circ \pi$ and is bounded. $\blacksquare$

The condition is needed: if $Y$ is empty, then $X \times Y$ is empty, and so pseudocompact, whatever $X$ is.
