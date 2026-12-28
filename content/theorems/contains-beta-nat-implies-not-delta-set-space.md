---
name: 'A $\Delta$-space cannot contain $\beta\mathbb N$'
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~delta-set-space
status: lean
lean: TopologyByExample.ContainsBetaNat.not_deltaSet
---
## Statement

No space [containing a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md)
is a [$\Delta$-space](../properties/delta-set-space.md).

## Proof

An embedded copy of $\beta\mathbb N$ would inherit the $\Delta$ property,
by restricting the open expansions to the copy. Since $\beta\mathbb N$
is compact Hausdorff, this would
[make it scattered](countably-compact-urysohn-delta-set-space-imply-scattered.md),
whereas [it is not scattered](../spaces/stone-cech-naturals/scattered.md).
$\blacksquare$
