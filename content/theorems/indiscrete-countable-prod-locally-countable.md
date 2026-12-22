---
name: "Local countability and the countable indiscrete product"
kind: transfer
operator: indiscrete-countable-prod
rule: iff-all
property: locally-countable
status: lean
lean: TopologyByExample.IndiscreteProducts.locallyCountable_iff
---
## Statement

A space $X$ is [locally countable](../properties/locally-countable.md) if and only if its [countable indiscrete product](../operators/indiscrete-countable-prod.md) $X\times I_{\aleph_0}$ is.

## Proof

If $N$ is a countable neighbourhood of $x$ then $N\times I$ is a countable neighbourhood of $(x,i)$. Conversely, the slice $\{z:(z,i)\in M\}$ of a countable neighbourhood $M$ of $(x,i)$ is a countable neighbourhood of $x$. $\blacksquare$
