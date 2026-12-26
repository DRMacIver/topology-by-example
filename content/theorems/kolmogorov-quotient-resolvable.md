---
name: 'Resolvability lifts from the Kolmogorov quotient'
kind: transfer
operator: kolmogorov-quotient
clauses:
  - [~result.resolvable, arg1.resolvable]
status: lean
lean: TopologyByExample.ResolvableSpace.of_kolmogorov
---
## Statement

If the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$ is [resolvable](../properties/resolvable.md), so is $X$.

## Proof

The image of every open set is open, since every open set is a union
of indistinguishability classes. Thus the preimage of a dense set is
dense. Take the preimages of two disjoint dense sets. $\blacksquare$
