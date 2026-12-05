---
name: A paracompact product has a paracompact second factor if the first has a closed point
kind: transfer
operator: product
clauses:
  - [~arg1.has-closed-point, ~result.paracompact, arg2.paracompact]
status: lean
lean: TopologyByExample.paracompactSpace_of_prod_right
lean_proof: "fun hX hP ↦ by let := hX; let := hP; exact TopologyByExample.paracompactSpace_of_prod_right (X := X)"
---
## Statement

If $X \times Y$ is [paracompact](../properties/paracompact.md) and $X$ [has a closed point](../properties/has-closed-point.md), then $Y$ is paracompact.

## Proof

Choose a closed point $x_0 \in X$. The map $y \mapsto (x_0, y)$ is a homeomorphism of $Y$ onto the closed subset $\{x_0\} \times Y = \pi_1^{-1}(\{x_0\})$ of $X \times Y$. Since [closed subspaces of paracompact spaces are paracompact](closed-subspace-paracompact.md), $Y$ is paracompact. $\blacksquare$
