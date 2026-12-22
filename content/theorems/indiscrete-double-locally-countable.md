---
name: "Local countability and the indiscrete double"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: locally-countable
status: lean
lean: TopologyByExample.IndiscreteProducts.locallyCountable_iff
---
## Statement

A space $X$ is [locally countable](../properties/locally-countable.md) if and only if its [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ is.

## Proof

If $N$ is a countable neighbourhood of $x$ then $N\times I$ is a countable neighbourhood of $(x,i)$. Conversely, the slice $\{z:(z,i)\in M\}$ of a countable neighbourhood $M$ of $(x,i)$ is a countable neighbourhood of $x$. $\blacksquare$
