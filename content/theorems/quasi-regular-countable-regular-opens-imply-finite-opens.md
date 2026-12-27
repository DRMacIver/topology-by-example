---
name: "Quasi-regularity and finiteness of the topology"
kind: implication
hypotheses: [quasi-regular, countably-many-regular-open-sets]
conclusion: finitely-many-open-sets
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.finite_opens
---
## Statement

A [quasi-regular](../properties/quasi-regular.md) space with
[countably many regular open sets](../properties/countably-many-regular-open-sets.md)
has [finitely many open sets](../properties/finitely-many-open-sets.md).

## Proof

Every open set is [clopen](quasi-regular-countable-regular-opens-imply-partition.md),
so is regular open. There are only [finitely many](finite-regular-open-algebra.md)
regular open sets. $\blacksquare$
