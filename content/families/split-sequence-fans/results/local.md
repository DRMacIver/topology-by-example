---
name: 'A compact neighbourhood forces a compact fibre'
order: 9
status: lean
lean: TopologyByExample.SplitSequences.Data.local_iff
---
## Statement

For nonempty $X$ the fan is
[weakly locally compact](../../../properties/weakly-locally-compact.md)
if and only if $F$ is compact.

## Proof

*Sufficiency.* Each [cell and basic tail](compact-tails.md)
is a compact neighbourhood of each of its points.

*Necessity.* A compact neighbourhood of $p_x$ contains a tail
$R(x,k)$, hence the entire [closed cell](cells.md) $F_{x,k}$.
It follows that $F_{x,k}$ and thus $F$ are compact. $\blacksquare$
