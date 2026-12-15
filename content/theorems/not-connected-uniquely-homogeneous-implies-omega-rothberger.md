---
name: A space that is not connected and is uniquely homogeneous is ω-Rothberger
kind: implication
hypotheses:
- ~connected
- uniquely-homogeneous
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.T390
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T390 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is not connected](../properties/connected.md) and [is uniquely homogeneous](../properties/uniquely-homogeneous.md), then $X$ [is ω-Rothberger](../properties/omega-rothberger.md).

## Proof

$X$ [is discrete](uniquely-homogeneous-not-connected-implies-discrete.md), [is finite](discrete-uniquely-homogeneous-implies-finite.md), and [is countable](finite-implies-countable.md). Thus $X$ [is ω-Rothberger](countable-implies-omega-rothberger.md). $\blacksquare$

## Examples

* [The Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is not connected and is not ω-Rothberger.
* [The two-point discrete space](../spaces/finite-discrete/index.md) is not connected and is uniquely homogeneous.
* [Van Mill’s Boolean group](../spaces/van-mill-boolean-group/index.md) is not ω-Rothberger and is uniquely homogeneous.
