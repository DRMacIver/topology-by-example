---
name: A space that is semilocally contractible and sequentially discrete is a GO-space
kind: implication
hypotheses:
- semilocally-contractible
- sequentially-discrete
conclusion: go-space
status: lean
lean: TopologyByExample.ForbiddenTriples.T590
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T590 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [is a GO-space](../properties/go-space.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is linearly orderable](discrete-implies-linearly-orderable.md).

Thus $X$ [is a GO-space](linearly-orderable-implies-go-space.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is not a GO-space and is semilocally contractible.
* [The doubled Novák space](../spaces/double-novak/index.md) is not a GO-space and is sequentially discrete.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is sequentially discrete.
