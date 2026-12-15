---
name: Strategically Rothberger spaces are $\omega$-Rothberger
kind: implication
hypotheses: [strategically-rothberger]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.CoverGames.Wins.omegaSelection
references:
  - {source: caruvana-clontz-holshouser-2024-selection, locator: "Theorem 4.5(2), p. 528"}
---
## Statement

Every [strategically Rothberger](../properties/strategically-rothberger.md)
space is [$\omega$-Rothberger](../properties/omega-rothberger.md).

## Proof

Use the [induction for the Menger game](strategically-menger-implies-omega-menger.md)
with a winning Rothberger strategy. For $n=0$ select one member per cover.
At the induction step, the selection from each replacement cover consists
of one intersection. It comes from a response consisting of just one
open set, so we again retain exactly one member of each original cover.
The same branch argument and partition into subsequences prove the claim.
$\blacksquare$
