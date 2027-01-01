---
name: Every second countable locally compact sober space is quasi-Polish
kind: implication
hypotheses: [second-countable, locally-compact, sober]
conclusion: quasi-polish
status: lean
lean: TopologyByExample.QuasiPolishSpace.of_locallyCompact
references:
  - {source: de-brecht-quasi-polish, locator: "Theorem 44", note: "the theorem"}
---
## Statement

Every [second countable](../properties/second-countable.md) [locally compact](../properties/locally-compact.md) [sober](../properties/sober.md) space is [quasi-Polish](../properties/quasi-polish.md).

## Proof

Take a countable base including $X$. For each pair of basic opens cover their intersection by all basic opens contained in a compact subset of the intersection. Local compactness makes this a cover.

Apply the [cover criterion](quasi-metric-cover-criterion.md). For a sequence satisfying its conditions, its closed set $F$ of cluster points meets every such intersection eventually containing the sequence. Indeed, the sequence is eventually in a single member of the cover and hence in the corresponding compact set. In particular $F$ is nonempty. Every basic open meeting $F$ contains infinitely many terms and therefore eventually contains the sequence. Thus two basic opens meeting $F$ meet it jointly. This proves irreducibility. The generic point of $F$ belongs to precisely the basic opens meeting $F$, as required. $\blacksquare$
