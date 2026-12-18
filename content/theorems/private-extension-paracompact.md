---
name: Paracompactness in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: paracompact
status: lean
lean: TopologyByExample.PrivateExtension.paracompact_iff
---
## Statement

The [private extension](../operators/private-extension.md) is paracompact
if and only if $X$ is paracompact.

## Proof

Restrict an open cover to $X$, take a locally finite open refinement
there and expand each member. The expansions cover the extension and
refine the original cover since any open set contains the expansion of
its trace. The family remains locally finite under inverse image by $\pi$.
Conversely, the property passes to the closed subspace $X$. $\blacksquare$
