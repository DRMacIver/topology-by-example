---
name: "The power-continuum indiscrete product of a nonempty space has a convergent sequence"
kind: transfer
operator: indiscrete-power-prod
clauses:
  - [arg1.empty-space-property, result.has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.IndiscreteProducts.empty_or_convergent
---
## Statement

If $X$ is nonempty, then its [power-continuum indiscrete product](../operators/indiscrete-power-prod.md) $X\times I_{2^{\mathfrak{c}}}$ has a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Choose distinct $i_0,i_1,\ldots$ in the factor. Every open set containing $(x,i_0)$ contains all the points $(x,i_n)$, so they converge to it. $\blacksquare$
