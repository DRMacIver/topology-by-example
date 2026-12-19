---
name: Countable tightness gives countable $\pi$-character in semiregular core-compact spaces
kind: implication
hypotheses: [semiregular, countable-tightness, core-compact]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.CountablePiCharacter.of_coreCompact
lean_proof: "@TopologyByExample.CountablePiCharacter.of_coreCompact X t h1 h2 h3"
---
## Statement

Every [semiregular](../properties/semiregular.md)
[core-compact](../properties/core-compact.md) space
of [countable tightness](../properties/countable-tightness.md)
has [countable $\pi$-character](../properties/countable-pi-character.md).

## Proof

Let $O$ be a nonempty open set and fix $x\in O$. By core-compactness
choose open neighbourhoods $V_m$ of $x$ with $V_0\ll O$ and
$V_{m+1}\ll V_m$ for all $m$. The
[way-below criterion](way-below-semiregular-local-pi-base.md)
gives a point of $O$ with a countable local $\pi$-base.
Such points are therefore dense, and countable tightness gives
[a countable local $\pi$-base at every point](dense-local-pi-bases-tightness.md).
$\blacksquare$
