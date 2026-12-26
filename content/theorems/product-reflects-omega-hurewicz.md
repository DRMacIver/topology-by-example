---
name: Projection and Hurewicz finite powers
kind: transfer
operator: product
clauses:
  - [~result.omega-hurewicz, arg1.omega-hurewicz]
exchange: true
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.factor
---
## Statement

If $Y$ is nonempty and $X\times Y$ has [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md), then so does $X$.
The same holds with the two factors exchanged.

## Proof

The projection onto $X$ is a continuous surjection since $Y$ is nonempty.
Apply [preservation by continuous images](omega-hurewicz-continuous-images.md). $\blacksquare$
