---
name: A space that is Stonean and weakly locally simply connected is finite
kind: implication
hypotheses:
- stonean
- weakly-locally-simply-connected
conclusion: finite
status: lean
lean: TopologyByExample.ForbiddenTriples.T001
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T001 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is Stonean](../properties/stonean.md) and [is weakly locally simply connected](../properties/weakly-locally-simply-connected.md), then $X$ [is finite](../properties/finite.md).

## Proof

$X$ [has open path components](weakly-locally-simply-connected-implies-open-path-components.md), [has open components](open-path-components-implies-open-components.md), and [is extremally disconnected](stonean-implies-extremally-disconnected.md). It follows that $X$ [is Hausdorff](stonean-implies-t2.md), [is totally separated](extremally-disconnected-t2-implies-totally-separated.md), and [is totally disconnected](totally-separated-implies-totally-disconnected.md).

It follows that $X$ [is discrete](open-components-totally-disconnected-implies-discrete.md) and [is compact](stonean-implies-compact.md). Thus $X$ [is finite](discrete-compact-implies-finite.md). $\blacksquare$

## Examples

* [The Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) is not finite and is Stonean.
* [The real line](../spaces/real-line/index.md) is not finite and is weakly locally simply connected.
* [The one-point space](../spaces/one-point-space/index.md) is Stonean and is weakly locally simply connected.
