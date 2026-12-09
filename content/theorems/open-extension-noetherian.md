---
name: An open extension is Noetherian iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: noetherian
status: lean
lean: TopologyByExample.OpenExtension.noetherianSpace_iff
---
## Statement

$X^{\triangledown}$ is [Noetherian](../properties/noetherian.md) if and only if $X$ is Noetherian.

## Proof

The whole space $X^{\triangledown}$ is compact, and the remaining open subsets of $X^{\triangledown}$ are precisely the open subsets of $X$. $\blacksquare$
