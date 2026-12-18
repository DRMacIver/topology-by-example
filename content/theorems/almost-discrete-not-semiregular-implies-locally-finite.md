---
name: 'Almost discrete spaces that fail semiregularity are locally finite'
kind: implication
hypotheses: [almost-discrete, ~semiregular]
conclusion: locally-finite
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.locallyFinite_of_not_semiregular
cross_ids:
  pi-base: [T000672]
---
## Statement

Every almost discrete space that is not semiregular is locally finite.

## Proof

Write $p$ for the nonisolated point. If $p$ has no finite neighbourhood,
then each isolated singleton is regular open. Indeed, its closure can
add only $p$, and this finite closure cannot contain $p$ in its interior.
Every open neighbourhood of $p$ is clopen since its complement consists
of isolated points. These neighbourhoods and the isolated singletons
would give a base of regular open sets. Hence $p$ has a finite
neighbourhood, as do all the isolated points. $\blacksquare$
