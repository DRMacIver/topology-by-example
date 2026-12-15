---
name: A space that is semilocally contractible and totally path disconnected is well-filtered
kind: implication
hypotheses:
- semilocally-contractible
- totally-path-disconnected
conclusion: well-filtered
status: lean
lean: TopologyByExample.ForbiddenTriples.T361
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T361 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [is well-filtered](../properties/well-filtered.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is scattered](discrete-implies-scattered.md). It follows that $X$ [is T₁](totally-path-disconnected-implies-t1.md), [is T₀](t1-implies-t0.md), and [is sober](scattered-t0-implies-sober.md).

Thus $X$ [is well-filtered](sober-implies-well-filtered.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is totally path disconnected.
* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is semilocally contractible and is not well-filtered.
* [The coherent row fan](../spaces/coherent-fan/index.md) is totally path disconnected and is not well-filtered.
