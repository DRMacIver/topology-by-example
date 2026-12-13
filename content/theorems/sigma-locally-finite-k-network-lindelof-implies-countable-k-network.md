---
name: A σ-locally finite $k$-network in a Lindelöf space is countable
kind: implication
hypotheses:
- sigma-locally-finite-k-network
- lindelof
conclusion: countable-k-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.countable_of_lindelof
cross_ids:
  pi-base:
  - T000387
---
## Statement

Every [Lindelöf](../properties/lindelof.md) space with a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md) has a [countable $k$-network](../properties/countable-k-network.md).

## Proof

For each locally finite family, cover the space by open sets meeting only finitely many members of the family. A countable subcover meets every nonempty member, so the family is countable. A countable union of such families is again countable. $\blacksquare$
