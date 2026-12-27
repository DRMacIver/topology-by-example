---
name: An open extension is locally contractible iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: locally-contractible
status: lean
lean: TopologyByExample.OpenExtension.localContractible_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$
is [locally contractible](../properties/locally-contractible.md) if and
only if $X$ is locally contractible.

## Proof

*Suppose $X$ is locally contractible.* Take a basis of contractible open
sets for $X$. These sets are open in the extension, and the only
neighbourhood of the new point is the whole extension. Since
[the extension is contractible](open-extension-contractible.md), adjoining
it to the basis gives a basis of contractible open sets for $X^{\triangledown}$.

*Suppose $X^{\triangledown}$ is locally contractible.* Since $X$ is
[an open subspace](open-extension-open-subspace.md), every open subset
of $X$ is open in the extension. It is therefore a union of contractible
open sets contained in $X$, each open in $X$ as well. $\blacksquare$
