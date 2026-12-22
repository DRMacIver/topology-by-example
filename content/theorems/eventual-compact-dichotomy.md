---
name: 'Relative compactness from eventual compact selections and the $P$-ideal dichotomy'
kind: general
concerns:
  properties: [k1-space, k-menger, sigma-relatively-compact]
status: lean
lean: TopologyByExample.CoverGames.EventualCompactSelection.sigmaRelative
---
## Statement

Assume the [$P$-ideal dichotomy](compact-finite-p-ideal-dichotomy.md)
on the underlying set of a [compactly coherent](../properties/k1-space.md)
space $X$. If $X$ admits
[eventual finite selections for compact covers](eventual-compact-groupable.md),
then it is [σ-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

Eventual selections imply the $k$-Menger property, hence
[$k$-Lindelöfness](k-menger-implies-k-lindelof.md) and
[Lindelöfness](k-lindelof-implies-lindelof.md).
The compact-finite sets [form a $P$-ideal](eventual-compact-p-ideal.md).
The [dichotomy applied to this ideal](compact-finite-p-ideal-dichotomy.md)
now gives a countable cover by relatively compact sets. $\blacksquare$
