---
name: A σ-locally finite network in a Lindelöf space is countable
kind: implication
hypotheses:
- sigma-locally-finite-network
- lindelof
conclusion: countable-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_lindelof
cross_ids:
  pi-base:
  - T000376
---
## Statement

Every [Lindelöf](../properties/lindelof.md) space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md) has a [countable network](../properties/countable-network.md).

## Proof

For each locally finite family, cover the space by open sets meeting only finitely many members of the family. A countable subcover meets every nonempty member, so the family is countable. A countable union of such families is again countable. $\blacksquare$
