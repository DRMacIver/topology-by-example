---
name: Countable metacompactness in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: countably-metacompact
status: lean
lean: TopologyByExample.PrivateExtension.countablyMetacompact_iff
---
## Statement

The [private extension](../operators/private-extension.md) is countably metacompact
if and only if $X$ is countably metacompact.

## Proof

Restrict a countable open cover to $X$, take a point-finite open refinement
there and expand each member. The expansions cover the extension and
refine the original cover since any open set contains the expansion of
its trace. The family remains point-finite under inverse image by $\pi$.
Conversely, the property passes to the closed subspace $X$. $\blacksquare$
