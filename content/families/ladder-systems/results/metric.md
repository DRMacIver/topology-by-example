---
name: 'A common separation criterion'
order: 13
status: lean
lean: TopologyByExample.LadderSystems.Data.equivalences
---
## Statement

Metrizability, having a point-countable basis, meta-Lindelöfness
and collectionwise Hausdorffness are equivalent for $X$.
They hold if and only if all the ladders admit pairwise disjoint tails.

## Proof

*Sufficiency.* Pairwise disjoint tails give the cutoff in the
[subspace criterion](subspaces.md) for $Y=X$.

*Necessity.* Conversely the criterion gives a cutoff, and here
every node is retained. $\blacksquare$
