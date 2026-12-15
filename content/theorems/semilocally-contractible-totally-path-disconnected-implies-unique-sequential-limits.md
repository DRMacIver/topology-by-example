---
name: A space that is semilocally contractible and totally path disconnected has unique sequential limits
kind: implication
hypotheses:
- semilocally-contractible
- totally-path-disconnected
conclusion: unique-sequential-limits
status: lean
lean: TopologyByExample.ForbiddenTriples.T430
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T430 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is totally path disconnected](../properties/totally-path-disconnected.md), then $X$ [has unique sequential limits](../properties/unique-sequential-limits.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is extremally disconnected](discrete-implies-extremally-disconnected.md). It follows that $X$ [is a CW-complex](discrete-implies-cw-complex.md), [is Hausdorff](cw-complex-implies-t2.md), and [is sequentially discrete](extremally-disconnected-t2-implies-sequentially-discrete.md).

Thus $X$ [has unique sequential limits](sequentially-discrete-implies-unique-sequential-limits.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is totally path disconnected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is semilocally contractible and does not have unique sequential limits.
* [The two-limit row fan](../spaces/multi-fan/index.md) is totally path disconnected and does not have unique sequential limits.
