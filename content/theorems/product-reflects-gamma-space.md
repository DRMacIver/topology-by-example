---
name: Projection and the γ property
kind: transfer
operator: product
clauses:
  - [~result.gamma-space, arg1.gamma-space]
exchange: true
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.factor
---
## Statement

If $Y$ is nonempty and $X\times Y$ has [the Gerlits–Nagy γ property](../properties/gamma-space.md), then so does $X$.
The same holds with the two factors exchanged.

## Proof

The projection onto $X$ is a continuous surjection since $Y$ is nonempty.
Apply [preservation by continuous images](gerlits-nagy-continuous-image.md). $\blacksquare$
