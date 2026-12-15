---
name: A space that is basically disconnected and a Dowker space does not have open components
kind: implication
hypotheses:
- basically-disconnected
- dowker
conclusion: ~open-components
status: lean
lean: TopologyByExample.ForbiddenTriples.T518
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T518 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is basically disconnected](../properties/basically-disconnected.md) and [is a Dowker space](../properties/dowker.md), then $X$ [does not have open components](../properties/open-components.md).

## Proof

$X$ [is normal Hausdorff](dowker-implies-normal-hausdorff.md), [is normal](normal-hausdorff-implies-normal.md), and [is Hausdorff](normal-hausdorff-implies-t2.md). It follows that $X$ [is R₁](t2-implies-r1.md), [is R₀](r1-implies-r0.md), and [is completely regular](normal-r0-implies-completely-regular.md).

It follows that $X$ [is strongly zero-dimensional](basically-disconnected-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is sober](t2-implies-sober.md). It follows that $X$ [is T₀](sober-implies-t0.md), [is totally separated](zero-dimensional-t0-implies-totally-separated.md), and [is totally disconnected](totally-separated-implies-totally-disconnected.md).

It follows that $X$ [is not countably paracompact](dowker-implies-not-countably-paracompact.md), [is not fully T₄](fully-t4-implies-countably-paracompact.md), and [is not discrete](discrete-implies-fully-t4.md). Thus $X$ [does not have open components](open-components-totally-disconnected-implies-discrete.md). $\blacksquare$

## Examples

* [Rudin’s Dowker space](../spaces/rudin-dowker-space/index.md) is basically disconnected and is a Dowker space.
* [The empty space](../spaces/empty-space/index.md) is basically disconnected and has open components.
* [The complete arc space over Rudin’s Dowker space](../spaces/rudin-arc-space/index.md) is a Dowker space and has open components.
