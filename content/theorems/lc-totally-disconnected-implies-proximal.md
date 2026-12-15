---
name: A space that is $LC$ and totally disconnected is proximal
kind: implication
hypotheses:
- lc
- totally-disconnected
conclusion: proximal
status: lean
lean: TopologyByExample.ForbiddenTriples.T636
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T636 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is $LC$](../properties/lc.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [is proximal](../properties/proximal.md).

## Proof

$X$ [is semilocally contractible](lc-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is totally path disconnected](totally-disconnected-implies-totally-path-disconnected.md). It follows that $X$ [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md), [is metrizable](discrete-implies-metrizable.md), and [is pseudometrizable](metrizable-implies-pseudometrizable.md).

Thus $X$ [is proximal](pseudometrizable-implies-proximal.md). $\blacksquare$

## Examples

* [The Sierpiński space](../spaces/sierpinski-space/index.md) is $LC$ and is not proximal.
* [The empty space](../spaces/empty-space/index.md) is $LC$ and is totally disconnected.
* [Misra’s $E_0$](../spaces/misra-e0/index.md) is not proximal and is totally disconnected.
