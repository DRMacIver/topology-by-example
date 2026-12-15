---
name: A space that is Alexandrov and weakly contractible is pseudocompact
kind: implication
hypotheses:
- alexandrov
- weakly-contractible
conclusion: pseudocompact
status: lean
lean: TopologyByExample.ForbiddenTriples.T489
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T489 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is Alexandrov](../properties/alexandrov.md) and [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is pseudocompact](../properties/pseudocompact.md).

## Proof

$X$ [is a P-space](alexandrov-implies-p-space.md), [is path connected](weakly-contractible-implies-path-connected.md), and [is connected](path-connected-implies-connected.md). It follows that $X$ [is strongly connected](p-space-connected-strongly-connected.md).

Thus $X$ [is pseudocompact](strongly-connected-implies-pseudocompact.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is Alexandrov and is not pseudocompact.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is Alexandrov and is weakly contractible.
* [The real line](../spaces/real-line/index.md) is not pseudocompact and is weakly contractible.
