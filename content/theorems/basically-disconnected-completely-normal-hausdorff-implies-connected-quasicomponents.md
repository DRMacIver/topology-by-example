---
name: A space that is basically disconnected and completely normal Hausdorff has connected quasicomponents
kind: implication
hypotheses:
- basically-disconnected
- completely-normal-hausdorff
conclusion: connected-quasicomponents
status: lean
lean: TopologyByExample.ForbiddenTriples.T480
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T480 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is completely normal Hausdorff](../properties/completely-normal-hausdorff.md), then $X$ [has connected quasicomponents](../properties/connected-quasicomponents.md).

## Proof

$X$ [is completely normal](completely-normal-hausdorff-implies-completely-normal.md), [is normal](completely-normal-implies-normal.md), and [is Hausdorff](completely-normal-hausdorff-implies-t2.md). It follows that $X$ [is R₁](t2-implies-r1.md), [is R₀](r1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md) and [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md). Thus $X$ [has connected quasicomponents](zero-dimensional-implies-connected-quasicomponents.md). $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is basically disconnected and is completely normal Hausdorff.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is basically disconnected and does not have connected quasicomponents.
* [Nested rectangles](../spaces/nested-rectangles/index.md) is completely normal Hausdorff and does not have connected quasicomponents.
