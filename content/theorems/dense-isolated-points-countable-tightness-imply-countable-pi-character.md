---
name: 'Countable $\pi$-character from dense isolated points and countable tightness'
kind: implication
hypotheses: [countable-tightness, dense-isolated-points]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.Cardinals.countablePiCharacter_of_denseIsolated
---
## Statement

A space with [dense isolated points](../properties/dense-isolated-points.md)
and [countable tightness](../properties/countable-tightness.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

Each point belongs to the closure of the isolated points, hence to the
closure of a countable subset of them. The open singletons corresponding
to this subset form a countable local $\pi$-base at that point. $\blacksquare$
