---
name: A space that is not bihomogeneous and is a Stone space does not have open components
kind: implication
hypotheses:
- ~bihomogeneous
- stone-space
conclusion: ~open-components
status: lean
lean: TopologyByExample.ForbiddenTriples.T131
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T131 _ _ h1 hn h2)
---
## Statement

If a space $X$ [is not bihomogeneous](../properties/bihomogeneous.md) and [is a Stone space](../properties/stone-space.md), then $X$ [does not have open components](../properties/open-components.md).

## Proof

$X$ [is totally disconnected](stone-space-implies-totally-disconnected.md), [is not strongly 2-homogeneous](strongly-2-homogeneous-implies-bihomogeneous.md), and [is not discrete](discrete-implies-strongly-2-homogeneous.md). Thus $X$ [does not have open components](open-components-totally-disconnected-implies-discrete.md). $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is not bihomogeneous and has open components.
* [The Fort space of cardinality $2^{\mathfrak{c}}$](../spaces/fort-two-to-c/index.md) is not bihomogeneous and is a Stone space.
* [The empty space](../spaces/empty-space/index.md) has open components and is a Stone space.
