---
name: A paracompact product has a paracompact first factor if the second has a closed point
kind: transfer
operator: product
clauses:
  - [~arg2.has-closed-point, ~result.paracompact, arg1.paracompact]
status: lean
lean: TopologyByExample.paracompactSpace_of_prod_left
lean_proof: "fun hY hP ↦ by let := hY; let := hP; exact TopologyByExample.paracompactSpace_of_prod_left (Y := Y)"
---
## Statement

If $X \times Y$ is [paracompact](../properties/paracompact.md) and $Y$ [has a closed point](../properties/has-closed-point.md), then $X$ is paracompact.

## Proof

Choose a closed point $y_0 \in Y$. The map $x \mapsto (x, y_0)$ is a homeomorphism of $X$ onto the closed subset $X \times \{y_0\} = \pi_2^{-1}(\{y_0\})$ of $X \times Y$. Since [closed subspaces of paracompact spaces are paracompact](closed-subspace-paracompact.md), $X$ is paracompact. $\blacksquare$
