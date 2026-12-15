---
name: A space that has open path components and is sequentially discrete is meta-Lindelöf
kind: implication
hypotheses:
- open-path-components
- sequentially-discrete
conclusion: meta-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T375
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T375 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is a CW-complex](discrete-implies-cw-complex.md). It follows that $X$ [is paracompact](cw-complex-implies-paracompact.md) and [is metacompact](paracompact-implies-metacompact.md).

Thus $X$ [is meta-Lindelöf](metacompact-implies-meta-lindelof.md). $\blacksquare$

## Examples

* [The long ray](../spaces/long-ray/index.md) is not meta-Lindelöf and has open path components.
* [Novak's space](../spaces/novak-space/index.md) is not meta-Lindelöf and is sequentially discrete.
* [The empty space](../spaces/empty-space/index.md) has open path components and is sequentially discrete.
