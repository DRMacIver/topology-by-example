---
name: A space that is totally disconnected and weakly locally contractible is meta-Lindelöf
kind: implication
hypotheses:
- totally-disconnected
- weakly-locally-contractible
conclusion: meta-lindelof
status: lean
lean: TopologyByExample.ForbiddenTriples.T081
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T081 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [is meta-Lindelöf](../properties/meta-lindelof.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), [is a CW-complex](discrete-implies-cw-complex.md), and [is paracompact](cw-complex-implies-paracompact.md).

It follows that $X$ [is metacompact](paracompact-implies-metacompact.md). Thus $X$ [is meta-Lindelöf](metacompact-implies-meta-lindelof.md). $\blacksquare$

## Examples

* [The first uncountable ordinal](../spaces/omega-one/index.md) is not meta-Lindelöf and is totally disconnected.
* [The left ray topology on $\omega_1$](../spaces/left-ray-omega-one/index.md) is not meta-Lindelöf and is weakly locally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly locally contractible.
