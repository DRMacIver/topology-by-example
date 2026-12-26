---
name: Projection and Hurewicz selection
kind: transfer
operator: product
clauses:
  - [~result.hurewicz, arg1.hurewicz]
exchange: true
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.SelectionPrinciples.Hurewicz.factor
---
## Statement

If $Y$ is nonempty and $X\times Y$ has [the Hurewicz property](../properties/hurewicz.md), then so does $X$.
The same holds with the two factors exchanged.

## Proof

The projection onto $X$ is a continuous surjection since $Y$ is nonempty.
Apply [preservation by continuous images](hurewicz-continuous-images.md). $\blacksquare$
