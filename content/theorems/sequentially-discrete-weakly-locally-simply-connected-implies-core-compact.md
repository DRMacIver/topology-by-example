---
name: A space that is sequentially discrete and weakly locally simply connected is core-compact
kind: implication
hypotheses:
- sequentially-discrete
- weakly-locally-simply-connected
conclusion: core-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T239
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T239 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly locally simply connected](../properties/weakly-locally-simply-connected.md), then $X$ [is core-compact](../properties/core-compact.md).

## Proof

$X$ [has open path components](weakly-locally-simply-connected-implies-open-path-components.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md), [is perfectly normal](cw-complex-implies-perfectly-normal.md), and [is linearly orderable](discrete-implies-linearly-orderable.md).

It follows that $X$ [is first countable](linearly-orderable-perfectly-normal-implies-first-countable.md), [is a P-space](discrete-implies-p-space.md), and [is locally compact](first-countable-p-space-implies-locally-compact.md). Thus $X$ [is core-compact](locally-compact-implies-core-compact.md). $\blacksquare$

## Examples

* [The club fan](../spaces/club-fan/index.md) is not core-compact and is sequentially discrete.
* [The finite-support power of the fork](../spaces/fork-power/index.md) is not core-compact and is weakly locally simply connected.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly locally simply connected.
