---
name: Local countable networks on closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: locally-countable-network
status: lean
lean: TopologyByExample.ClosedExtension.locallyCountableNetwork_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+=X\cup\{p\}$
[locally has a countable network](../properties/locally-countable-network.md)
if and only if $X$ does.

## Proof

At $x\in X$ take a neighbourhood $S$ in $X$ with a countable network.
Then $S\cup\{p\}$ is a neighbourhood of $x$ in $X^+$. Its subspace
topology is that of the closed extension of $S$, since the nonempty
open sets are precisely the relatively open sets of $S$ with $p$
adjoined. Thus it [has a countable network](closed-extension-countable-network.md).
At $p$ the open singleton suffices.

Conversely, the property
[passes to subspaces](subspace-locally-countable-network.md), in particular
to [$X$](closed-extension-closed-subspace.md). $\blacksquare$
