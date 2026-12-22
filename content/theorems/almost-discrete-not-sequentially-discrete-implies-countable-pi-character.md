---
name: 'Almost discrete spaces that fail sequential discreteness have countable π-character'
kind: implication
hypotheses: [almost-discrete, ~sequentially-discrete]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.piCharacter
cross_ids:
  pi-base: [T000912]
---
## Statement

Every almost discrete space that is not sequentially discrete has countable $\pi$-character.

## Proof

Take a sequence converging to $p$ that is not eventually equal to $p$.
Then $p$ must be the unique nonisolated point. The singletons of the
terms different from $p$ form a countable local $\pi$-base there, since
each neighbourhood of $p$ contains such a term. Each other point has
its singleton as an open neighbourhood. $\blacksquare$
