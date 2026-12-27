---
name: 'Factors of a nonempty countably pracompact product'
kind: transfer
operator: product
clauses:
  - [~result.countably-pracompact, arg1.countably-pracompact]
  - [~result.countably-pracompact, arg2.countably-pracompact]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CountablyPracompactSpace.factors
---
## Statement

If $X\times Y$ is nonempty and [countably pracompact](../properties/countably-pracompact.md),
then both factors are countably pracompact.

## Proof

Both projections are [continuous surjections](countably-pracompact-dense-images.md)
because both factors are nonempty. $\blacksquare$
