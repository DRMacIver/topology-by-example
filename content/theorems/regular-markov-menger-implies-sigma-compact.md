---
name: A space that is regular and Markov Menger is σ-compact
kind: implication
hypotheses:
- regular
- markov-menger
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.k7_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k7_1 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is regular](../properties/regular.md) and [is Markov Menger](../properties/markov-menger.md), then $X$ [is σ-compact](../properties/sigma-compact.md).

## Proof

The [Markov strategy gives σ-relative compactness](markov-menger-implies-sigma-relatively-compact.md).
Since $X$ is regular, [σ-relative compactness yields σ-compactness](regular-sigma-relatively-compact-implies-sigma-compact.md). $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is Markov Menger and is regular.
* [The pointed irrational extension of the real line](../spaces/pointed-irrational-extension/index.md) is Markov Menger and is not σ-compact.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is regular and is not σ-compact.
