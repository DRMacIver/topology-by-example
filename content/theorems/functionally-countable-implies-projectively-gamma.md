---
name: Functionally countable spaces are projectively γ
kind: implication
hypotheses: [functionally-countable]
conclusion: projectively-gamma
status: lean
lean: TopologyByExample.FunctionallyCountable.projectivelyGamma
---
## Statement

Every [functionally countable](../properties/functionally-countable.md) space is [projectively γ](../properties/projectively-gamma.md).

## Proof

Each metrizable image is [countable](functionally-countable-metrizable-images.md).
Exhaust it by increasing finite sets. From any open $\omega$-cover
choose for each finite set a member containing that set. Each point
is eventually covered. No one member can be chosen infinitely often
because each member misses some point, so the chosen family is infinite
and is a $\gamma$-cover. $\blacksquare$
