---
name: An open extension is second countable iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: second-countable
status: lean
lean: TopologyByExample.OpenExtension.secondCountableTopology_iff
---
## Statement

$X^{\triangledown}$ is [second countable](../properties/second-countable.md) if and only if $X$ is second countable.

## Proof

*If $X$ is second countable.* A countable base of $X$ together with the set $X^{\triangledown}$ is a countable base of $X^{\triangledown}$: an open set containing $p$ is $X^{\triangledown}$, and an open set not containing $p$ is open in $X$.

*If $X^{\triangledown}$ is second countable.* By the theorem that [$X$ is an open subspace of $X^{\triangledown}$](open-extension-open-subspace.md), $X$ is a subspace of $X^{\triangledown}$, and a subspace of a second countable space is second countable. $\blacksquare$
