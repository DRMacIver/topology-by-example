---
name: A space that is totally separated and weakly locally simply connected is $\alpha_{1.5}$
kind: implication
hypotheses:
- totally-separated
- weakly-locally-simply-connected
conclusion: alpha-1-5
status: lean
lean: TopologyByExample.ForbiddenTriples.T524
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T524 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally separated](../properties/totally-separated.md) and [is weakly locally simply connected](../properties/weakly-locally-simply-connected.md), then $X$ [is $\alpha_{1.5}$](../properties/alpha-1-5.md).

## Proof

$X$ [has open path components](weakly-locally-simply-connected-implies-open-path-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), [is a CW-complex](discrete-implies-cw-complex.md), and [is perfectly normal](cw-complex-implies-perfectly-normal.md).

It follows that $X$ [is linearly orderable](discrete-implies-linearly-orderable.md), [is first countable](linearly-orderable-perfectly-normal-implies-first-countable.md), and [is $\alpha_{1}$](first-countable-implies-alpha-1.md). Thus $X$ [is $\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md). $\blacksquare$

## Examples

* [The sequential fan](../spaces/sequential-fan/index.md) is not $\alpha_{1.5}$ and is totally separated.
* [The continuum cube](../spaces/continuum-cube/index.md) is not $\alpha_{1.5}$ and is weakly locally simply connected.
* [The one-point space](../spaces/one-point-space/index.md) is totally separated and is weakly locally simply connected.
