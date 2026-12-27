---
property: countable-chain-condition
value: true
when: [dense]
status: lean
lean: TopologyByExample.InitialRows.ccc
---
Choose one nonempty window inside each member of a pairwise disjoint
family of nonempty open sets. Replace each window by the cylinder of
full rows in $2^L$ passing the same tests. Intersecting cylinders would
give compatible tests, hence [a prefix](../results/windows.md)
belonging to both windows.

The cylinders are therefore disjoint. If there were uncountably many,
the [$\Delta$-system lemma](../../../theorems/finite-delta-system.md) applied to their finite sets of positions
would give uncountably many whose pairwise intersections are the same
finite set $R$. Two of the tests would agree on $R$, contrary to
disjointness. $\blacksquare$
