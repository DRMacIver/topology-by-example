---
name: The closed extension is a P-space iff the base space is
kind: transfer
operator: closed-extension
rule: iff-all
property: p-space
status: lean
lean: TopologyByExample.SampleTrivialResolutions.closedExtension_pSpace_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^*$ of a space $X$ is a [P-space](../properties/p-space.md) if and only if $X$ is a P-space.

## Proof

Every open subset of $X^*$ is either $X^*$ itself or an open subset of $X$. Consequently, a countable intersection of open subsets of $X^*$ is either $X^*$ or a countable intersection of open subsets of $X$, which is open in $X^*$ if and only if every countable intersection of open subsets of $X$ is open in $X$. $\blacksquare$
