---
name: "The double-power-continuum single-point blow-up of a nonempty space has a convergent sequence"
kind: transfer
operator: single-point-super-blowup
clauses:
  - [arg1.empty-space-property, result.has-nontrivial-convergent-sequence]
status: lean
lean: TopologyByExample.IndiscreteProducts.blowBy_convergent
---
## Statement

If $X$ is nonempty, then its [double-power-continuum single-point blow-up](../operators/single-point-super-blowup.md) $\hat X$ has a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).

## Proof

Choose distinct added points $d_0,d_1,\ldots$. Every open set containing $d_0$ contains all of them, so they converge to it. $\blacksquare$
