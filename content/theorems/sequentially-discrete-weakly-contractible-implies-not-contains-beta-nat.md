---
name: A space that is sequentially discrete and weakly contractible does not contain a copy of $\beta\mathbb{N}$
kind: implication
hypotheses:
- sequentially-discrete
- weakly-contractible
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.ForbiddenTriples.T194
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T194 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [is sequentially discrete](../properties/sequentially-discrete.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [does not contain a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md).

## Proof

$X$ [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), [is path connected](weakly-contractible-implies-path-connected.md), and [has at most one point](totally-path-disconnected-path-connected-implies-subsingleton.md). By the [classification](subsingleton-characterisation.md), $X$ is homeomorphic to the [empty space](../spaces/empty-space/index.md) or the [one-point space](../spaces/one-point-space/index.md), so it does not contain a copy of $\beta\mathbb{N}$. $\blacksquare$

## Examples

* [The space $\beta\mathbb{N}$ with a free ultrafilter doubled](../spaces/double-ultrafilter/index.md) contains a copy of $\beta\mathbb{N}$ and is sequentially discrete.
* [The continuum cube](../spaces/continuum-cube/index.md) contains a copy of $\beta\mathbb{N}$ and is weakly contractible.
* [The one-point space](../spaces/one-point-space/index.md) is sequentially discrete and is weakly contractible.
