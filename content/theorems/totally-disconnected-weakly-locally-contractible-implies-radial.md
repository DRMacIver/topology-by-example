---
name: A space that is totally disconnected and weakly locally contractible is radial
kind: implication
hypotheses:
- totally-disconnected
- weakly-locally-contractible
conclusion: radial
status: lean
lean: TopologyByExample.ForbiddenTriples.T217
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T217 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally disconnected](../properties/totally-disconnected.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [is radial](../properties/radial.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md) and [is linearly orderable](discrete-implies-linearly-orderable.md).

Thus $X$ [is radial](linearly-orderable-implies-radial.md). $\blacksquare$

## Examples

* [Arens space](../spaces/arens-space/index.md) is not radial and is totally disconnected.
* [The continuum cube](../spaces/continuum-cube/index.md) is not radial and is weakly locally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally disconnected and is weakly locally contractible.
