---
name: A space that has a dispersion point and is weakly contractible is pseudocompact
kind: implication
hypotheses:
- ~dispersion-free
- weakly-contractible
conclusion: pseudocompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T511
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T511 _ _ h1 hn h2)
---
## Statement

If a space $X$ [has a dispersion point](../properties/dispersion-free.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is pseudocompact](../properties/pseudocompact.md).

## Proof

$X$ [has a dispersion point](not-has-dispersion-point-implies-dispersion-free.md), [is biconnected](dispersion-point-implies-biconnected.md), and [is path connected](weakly-contractible-implies-path-connected.md). It follows that $X$ [is strongly connected](biconnected-path-connected-implies-strongly-connected.md).

Thus $X$ [is pseudocompact](strongly-connected-implies-pseudocompact.md). $\blacksquare$

## Examples

* [The Erdős star](../spaces/erdos-star/index.md) has a dispersion point and is not pseudocompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has a dispersion point and is weakly contractible.
* [The real line](../spaces/real-line/index.md) is not pseudocompact and is weakly contractible.
