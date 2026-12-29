---
name: Local countable $k$-networks on closed extensions
kind: transfer
operator: closed-extension
rule: iff-all
property: locally-countable-k-network
status: lean
lean: TopologyByExample.ClosedExtension.locallyCountableKNetwork_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) $X^+=X\cup\{p\}$
[locally has a countable $k$-network](../properties/locally-countable-k-network.md)
if and only if $X$ does.

## Proof

Suppose $x\in X$ has a neighbourhood $S$ in $X$ with a countable
$k$-network. The neighbourhood $S\cup\{p\}$ of $x$ in $X^+$ carries
the topology of the closed extension of $S$. Indeed, its nonempty
open sets are obtained by adjoining $p$ to relatively open sets of $S$.
It therefore [has a countable $k$-network](closed-extension-countable-k-network.md).
The new point has the open singleton $\{p\}$ as a neighbourhood.

Conversely, the property
[passes to subspaces](subspace-locally-countable-k-network.md), in particular
to [$X$](closed-extension-closed-subspace.md). $\blacksquare$
