---
name: A space that is semilocally contractible and totally separated is strongly Choquet
kind: implication
hypotheses:
- semilocally-contractible
- totally-separated
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.ForbiddenTriples.T395
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T395 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is strongly Choquet](../properties/strongly-choquet.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [has open components](open-path-components-implies-open-components.md), and [is totally disconnected](totally-separated-implies-totally-disconnected.md). It follows that $X$ [is discrete](open-components-totally-disconnected-implies-discrete.md) and [is locally finite](discrete-implies-locally-finite.md).

Thus $X$ [is strongly Choquet](locally-finite-implies-strongly-choquet.md). $\blacksquare$

## Examples

* [Chen's core-compact dcpo](../spaces/chen-dcpo/index.md) is semilocally contractible and is not strongly Choquet.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is totally separated.
* [The space of rational numbers](../spaces/rationals/index.md) is not strongly Choquet and is totally separated.
