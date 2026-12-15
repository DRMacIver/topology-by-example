---
name: A space that is a CW-complex and ω-Rothberger is hemicompact
kind: implication
hypotheses:
- cw-complex
- omega-rothberger
conclusion: hemicompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T461
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T461 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is a CW-complex](../properties/cw-complex.md) and [is ω-Rothberger](../properties/omega-rothberger.md), then $X$ [is hemicompact](../properties/hemicompact.md).

## Proof

$X$ [is Hausdorff](cw-complex-implies-t2.md), [is Rothberger](omega-rothberger-implies-rothberger.md), and [is totally path disconnected](t2-rothberger-implies-totally-path-disconnected.md). It follows that $X$ [is locally path connected](cw-complex-implies-locally-path-connected.md), [is discrete](totally-path-disconnected-locally-path-connected-implies-discrete.md), and [is weakly locally compact](discrete-implies-weakly-locally-compact.md).

It follows that $X$ [is Menger](rothberger-implies-menger.md), [is Lindelöf](menger-implies-lindelof.md), and [is σ-compact](lindelof-weakly-locally-compact-implies-sigma-compact.md). Thus $X$ [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is a CW-complex and is not hemicompact.
* [The empty space](../spaces/empty-space/index.md) is a CW-complex and is ω-Rothberger.
* [The space of rational numbers](../spaces/rationals/index.md) is not hemicompact and is ω-Rothberger.
