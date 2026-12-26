---
name: Functional countability and the indiscrete double
kind: transfer
operator: indiscrete-double
rule: iff-all
property: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.prod_indiscrete_iff
---
## Statement

The [indiscrete double](../operators/indiscrete-double.md)
of $X$ is [functionally countable](../properties/functionally-countable.md) if and only if $X$ is.

## Proof

The first projection is onto. Each nonempty open rectangle takes
the whole indiscrete factor, so every open set in the product is
the preimage of an open set of $X$. Apply the
[inducing surjection theorem](functionally-countable-inducing-surjections.md). $\blacksquare$
