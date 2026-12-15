---
name: A space that is semilocally contractible and totally separated is pseudonormal
kind: implication
hypotheses:
- semilocally-contractible
- totally-separated
conclusion: pseudonormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T421
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T421 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is totally separated](../properties/totally-separated.md), then $X$ [is pseudonormal](../properties/pseudonormal.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [has open components](open-path-components-implies-open-components.md), and [is totally disconnected](totally-separated-implies-totally-disconnected.md). It follows that $X$ [is discrete](open-components-totally-disconnected-implies-discrete.md), [is metrizable](discrete-implies-metrizable.md), and [is regular](metrizable-implies-regular.md).

It follows that $X$ [is a P-space](discrete-implies-p-space.md). Thus $X$ [is pseudonormal](regular-p-space-implies-pseudonormal.md). $\blacksquare$

## Examples

* [The telophase space](../spaces/telophase/index.md) is not pseudonormal and is semilocally contractible.
* [The countable tightness modification of Novák’s space](../spaces/tight-novak/index.md) is not pseudonormal and is totally separated.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is totally separated.
