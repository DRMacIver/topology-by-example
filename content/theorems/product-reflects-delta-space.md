---
name: Projection and the δ property
kind: transfer
operator: product
clauses:
  - [~result.delta-space, arg1.delta-space]
exchange: true
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.factor
---
## Statement

If $Y$ is nonempty and $X\times Y$ has [the Gerlits–Nagy δ property](../properties/delta-space.md), then so does $X$.
The same holds with the two factors exchanged.

## Proof

The projection onto $X$ is a continuous surjection since $Y$ is nonempty.
Apply [preservation by continuous images](gerlits-nagy-delta-image.md). $\blacksquare$
