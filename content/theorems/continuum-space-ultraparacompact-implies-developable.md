---
name: A space that is a continuum and ultraparacompact is developable
kind: implication
hypotheses:
- continuum-space
- ultraparacompact
conclusion: developable
status: lean
lean: TopologyByExample.ForbiddenTriples.T798
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T798 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a continuum](../properties/continuum-space.md) and [is ultraparacompact](../properties/ultraparacompact.md), then $X$ [is developable](../properties/developable.md).

## Proof

$X$ [is connected](continuum-space-implies-connected.md), [is compact](continuum-space-implies-compact.md), and [is Hausdorff](continuum-space-implies-t2.md). It follows that $X$ [is realcompact](compact-hausdorff-implies-realcompact.md), [is completely regular](realcompact-implies-completely-regular.md), and [is ultranormal](ultraparacompact-implies-ultranormal.md).

It follows that $X$ [is strongly zero-dimensional](ultranormal-implies-strongly-zero-dimensional.md), [is zero-dimensional](completely-regular-strongly-zero-dimensional-implies-zero-dimensional.md), and [is indiscrete](connected-zero-dimensional-implies-indiscrete.md). It follows that $X$ [is second countable](indiscrete-implies-second-countable.md) and [is σ-compact](compact-implies-sigma-compact.md).

Thus $X$ [is developable](second-countable-t2-sigma-compact-implies-developable.md). $\blacksquare$

## Examples

* [Helly space](../spaces/helly-space/index.md) is a continuum and is not developable.
* [The empty space](../spaces/empty-space/index.md) is a continuum and is ultraparacompact.
* [Arens space](../spaces/arens-space/index.md) is not developable and is ultraparacompact.
