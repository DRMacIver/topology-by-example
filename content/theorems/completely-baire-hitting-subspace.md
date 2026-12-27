---
name: Complete Baireness by meeting large compacta
kind: general
concerns: {properties: [completely-baire, polish, compact, countable]}
status: lean
lean: TopologyByExample.CompletelyBaire.of_hits
---
## Statement

If a subspace $S$ of a [Polish](../properties/polish.md) space $Y$
meets every uncountable compact subset of $Y$, then $S$ is [completely Baire](../properties/completely-baire.md).

## Proof

For any relatively closed subset $F$ of $S$, let $K$ be its closure
in $Y$. The space $K$ is Polish, and $F=K\cap S$ meets every uncountable compact
subset of $K$. Thus $F$ is a [dense subspace meeting all such compacta](baire-dense-hitting-subspace.md),
hence Baire. $\blacksquare$
