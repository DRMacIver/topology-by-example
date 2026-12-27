---
name: 'Factors of a nonempty selectively pseudocompact product'
kind: transfer
operator: product
clauses:
  - [~result.selectively-pseudocompact, arg1.selectively-pseudocompact]
  - [~result.selectively-pseudocompact, arg2.selectively-pseudocompact]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.SelectivelyPseudocompactSpace.factors
---
## Statement

If $X\times Y$ is nonempty and [selectively pseudocompact](../properties/selectively-pseudocompact.md),
then both factors are selectively pseudocompact.

## Proof

Both projections are [continuous surjections](selectively-pseudocompact-dense-images.md)
because both factors are nonempty. $\blacksquare$
