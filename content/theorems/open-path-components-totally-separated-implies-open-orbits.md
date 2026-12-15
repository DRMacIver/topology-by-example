---
name: A space that has open path components and is totally separated has open homeomorphism orbits
kind: implication
hypotheses:
- open-path-components
- totally-separated
conclusion: open-orbits
status: lean
lean: TopologyByExample.ForbiddenTriples.T265
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T265 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [has open path components](../properties/open-path-components.md) and [is totally separated](../properties/totally-separated.md), then $X$ [has open homeomorphism orbits](../properties/open-orbits.md).

## Proof

$X$ [has open components](open-path-components-implies-open-components.md), [is totally disconnected](totally-separated-implies-totally-disconnected.md), and [is discrete](open-components-totally-disconnected-implies-discrete.md). It follows that $X$ [is strongly locally homogeneous](discrete-implies-slh.md).

Thus $X$ [has open homeomorphism orbits](slh-implies-open-orbits.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) does not have open homeomorphism orbits and has open path components.
* [The first uncountable ordinal](../spaces/omega-one/index.md) does not have open homeomorphism orbits and is totally separated.
* [The empty space](../spaces/empty-space/index.md) has open path components and is totally separated.
