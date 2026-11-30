---
name: An open extension is hyperconnected iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: hyperconnected
status: lean
lean: TopologyByExample.OpenExtension.preirreducibleSpace_iff
---
## Statement

$X^{\triangledown}$ is [hyperconnected](../properties/hyperconnected.md) if and only if $X$ is hyperconnected.

## Proof

*If $X$ is hyperconnected.* Let $U, V$ be nonempty open sets of $X^{\triangledown}$. If one of them contains $p$, it is $X^{\triangledown}$, and they meet. Otherwise both are nonempty open sets of $X$, and they meet.

*If $X^{\triangledown}$ is hyperconnected.* Nonempty open sets of $X$ are nonempty open sets of $X^{\triangledown}$, so any two of them meet. $\blacksquare$
