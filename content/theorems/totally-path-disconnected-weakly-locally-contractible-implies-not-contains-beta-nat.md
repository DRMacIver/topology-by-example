---
name: A space that is totally path disconnected and weakly locally contractible does not contain a copy of $\beta\mathbb{N}$
kind: implication
hypotheses:
- totally-path-disconnected
- weakly-locally-contractible
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.ForbiddenTriples.T526
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T526 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is totally path disconnected](../properties/totally-path-disconnected.md) and [is weakly locally contractible](../properties/weakly-locally-contractible.md), then $X$ [does not contain a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md).

## Proof

$X$ [is semilocally contractible](weakly-locally-contractible-implies-semilocally-contractible.md), [has open path components](semilocally-contractible-implies-open-path-components.md), and [is discrete](totally-path-disconnected-open-path-components-implies-discrete.md). It follows that $X$ [is a P-space](discrete-implies-p-space.md).

Thus $X$ [does not contain a copy of $\beta\mathbb{N}$](contains-beta-nat-implies-not-p-space.md). $\blacksquare$

## Examples

* [The space $\beta\mathbb{N}$ with a free ultrafilter doubled](../spaces/double-ultrafilter/index.md) contains a copy of $\beta\mathbb{N}$ and is totally path disconnected.
* [The continuum cube](../spaces/continuum-cube/index.md) contains a copy of $\beta\mathbb{N}$ and is weakly locally contractible.
* [The one-point space](../spaces/one-point-space/index.md) is totally path disconnected and is weakly locally contractible.
