---
name: A space that has open path components and is sequentially discrete has open homeomorphism orbits
kind: implication
hypotheses:
- open-path-components
- sequentially-discrete
conclusion: open-orbits
status: lean
lean: TopologyByExample.ForbiddenTriples.T428
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T428 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is sequentially discrete](../properties/sequentially-discrete.md), then $X$ [has open homeomorphism orbits](../properties/open-orbits.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), and [is strongly locally homogeneous](discrete-implies-slh.md). Thus $X$ [has open homeomorphism orbits](slh-implies-open-orbits.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) does not have open homeomorphism orbits and has open path components.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) does not have open homeomorphism orbits and is sequentially discrete.
* [The empty space](../spaces/empty-space/index.md) has open path components and is sequentially discrete.
