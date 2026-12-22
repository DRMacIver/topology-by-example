---
name: Metacompactness in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: metacompact
status: lean
lean: TopologyByExample.PrivateExtension.metacompact_iff
---
## Statement

The [private extension](../operators/private-extension.md) is metacompact
if and only if $X$ is metacompact.

## Proof

Restrict an open cover to $X$, take a point-finite open refinement
there and expand each member. The expansions cover the extension and
refine the original cover since any open set contains the expansion of
its trace. The family remains point-finite under inverse image by $\pi$.
Conversely, the property passes to the closed subspace $X$. $\blacksquare$
