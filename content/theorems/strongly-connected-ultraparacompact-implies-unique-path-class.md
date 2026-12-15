---
name: A space that is strongly connected and ultraparacompact has a unique path class for each pair of points
kind: implication
hypotheses:
- strongly-connected
- ultraparacompact
conclusion: unique-path-class
status: lean
lean: TopologyByExample.ForbiddenTriples.T294
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T294 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [is strongly connected](../properties/strongly-connected.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [has a unique path class for each pair of points](../properties/unique-path-class.md).

## Proof

Suppose instead that $X$ lacks a unique path class for some pair of points. It follows that $X$ [is ultranormal](ultraparacompact-implies-ultranormal.md), [is normal](ultranormal-implies-normal.md), and [is ultraconnected](normal-strongly-connected-implies-ultraconnected.md).

It follows that $X$ [is strongly paracompact](ultraparacompact-implies-strongly-paracompact.md), [is paracompact](strongly-paracompact-implies-paracompact.md), and [is metacompact](paracompact-implies-metacompact.md). It follows that $X$ [is connected](strongly-connected-implies-connected.md).

Every [space with at most one point](subsingleton-characterisation.md) has a unique path class for each pair of points. Since $X$ lacks a unique path class for some pair of points, it has at least two points. It follows that $X$ [is not totally disconnected](connected-totally-disconnected-implies-subsingleton.md).

Since $X$ is not totally disconnected, it is nonempty. It follows that $X$ [is not simply connected](simply-connected-implies-unique-path-class.md), [is not contractible](contractible-implies-simply-connected.md), and [is not compact](compact-ultraconnected-nonempty-implies-contractible.md).

But $X$ [is compact](ultraconnected-metacompact-implies-compact.md), a contradiction. $\blacksquare$

## Examples

* [The empty space](../spaces/empty-space/index.md) is strongly connected and is ultraparacompact.
* [The Kirch space](../spaces/kirch-space/index.md) is strongly connected and lacks a unique path class for some pair of points.
* [The space of rational numbers](../spaces/rationals/index.md) is ultraparacompact and lacks a unique path class for some pair of points.
