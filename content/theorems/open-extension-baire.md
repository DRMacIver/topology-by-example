---
name: An open extension is Baire iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: baire
status: lean
lean: TopologyByExample.OpenExtension.baireSpace_iff
---
## Statement

$X^{\triangledown}$ is [Baire](../properties/baire.md) if and only if $X$ is Baire.

## Proof

If $X$ is empty, both $X$ and the one-point space $X^{\triangledown}$ are Baire. Otherwise $X$ is a dense open subspace of $X^{\triangledown}$, so dense open subsets of $X^{\triangledown}$ restrict to dense open subsets of $X$ and conversely. $\blacksquare$
