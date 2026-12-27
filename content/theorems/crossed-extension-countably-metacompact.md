---
name: Countable metacompactness of crossed extensions
kind: transfer
operator: crossed-extension
rule: iff-all
property: countably-metacompact
status: lean
lean: TopologyByExample.CrossedExtension.countablyMetacompact_iff
---
## Statement

The [crossed extension](../operators/crossed-extension.md) of $X$ is
[countably metacompact](../properties/countably-metacompact.md) if and
only if $X$ is.

## Proof

*Suppose $X$ is countably metacompact.* The restriction of a countable open cover to $X$ is
countable. A point-finite open refinement on $X$ therefore exists and
[lifts to one on the extension](crossed-extension-metacompact.md).

*Conversely,* countable metacompactness [passes to the closed subspace](closed-subspace-countably-metacompact.md)
$X$. $\blacksquare$
