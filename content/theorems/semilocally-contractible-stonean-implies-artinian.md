---
name: A space that is semilocally contractible and Stonean is Artinian
kind: implication
hypotheses:
- semilocally-contractible
- stonean
conclusion: artinian
status: lean
lean: TopologyByExample.ForbiddenTriples.T180
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T180 _ _ hn h1 h2)
---
## Statement

If a space $X$ [is semilocally contractible](../properties/semilocally-contractible.md) and [is Stonean](../properties/stonean.md), then $X$ [is Artinian](../properties/artinian.md).

## Proof

$X$ [has open path components](semilocally-contractible-implies-open-path-components.md), [is extremally disconnected](stonean-implies-extremally-disconnected.md), and [is Hausdorff](stonean-implies-t2.md). It follows that $X$ [is sequentially discrete](extremally-disconnected-t2-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md).

It follows that $X$ [is compact](stonean-implies-compact.md), [is finite](discrete-compact-implies-finite.md), and [has finitely many open sets](finite-implies-finitely-many-open-sets.md). Thus $X$ [is Artinian](finitely-many-open-sets-implies-artinian.md). $\blacksquare$

## Examples

* [The real line](../spaces/real-line/index.md) is not Artinian and is semilocally contractible.
* [The Stone–Čech compactification of the natural numbers](../spaces/stone-cech-naturals/index.md) is not Artinian and is Stonean.
* [The one-point space](../spaces/one-point-space/index.md) is semilocally contractible and is Stonean.
