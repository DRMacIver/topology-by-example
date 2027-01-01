---
name: 'Every first-countable completely Baire $d$-space is sober'
kind: implication
hypotheses: [first-countable, d-space, completely-baire]
conclusion: sober
status: lean
lean: TopologyByExample.soberSpace_of_completelyBaire
---
## Statement

Every [first-countable](../properties/first-countable.md)
[completely Baire](../properties/completely-baire.md)
[$d$-space](../properties/d-space.md) is [sober](../properties/sober.md).

## Proof

Every irreducible closed subspace is Baire by complete Baireness.
The [sobriety criterion for first-countable $d$-spaces](first-countable-d-space-sobriety-baire.md)
therefore applies. $\blacksquare$
