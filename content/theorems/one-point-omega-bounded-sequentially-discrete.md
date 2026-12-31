---
name: 'Sequential discreteness at infinity over an $\omega$-bounded space'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.omega-bounded, ~arg1.sequentially-discrete, result.sequentially-discrete]
status: lean
lean: TopologyByExample.sequentiallyDiscreteSpace_onePoint_of_omegaBounded
lean_proof: "fun h s ↦ @TopologyByExample.sequentiallyDiscreteSpace_onePoint_of_omegaBounded X t h s"
---
## Statement

If $X$ is [$\omega$-bounded](../properties/omega-bounded.md) and
[sequentially discrete](../properties/sequentially-discrete.md),
then its [one-point compactification](../operators/one-point-compactification.md)
is sequentially discrete.

## Proof

A sequence converging to an ordinary point eventually lies in the
open copy of $X$, hence is eventually equal to that point. If it
converges to $\infty$, all its ordinary terms lie in a countable
subset of $X$ whose closure in $X$ is compact. The complement of
this closure is a neighbourhood of $\infty$, so the sequence is
eventually equal to $\infty$. $\blacksquare$
