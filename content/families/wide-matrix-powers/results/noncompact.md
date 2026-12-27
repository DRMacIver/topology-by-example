---
name: Failure of countable compactness
order: 2
status: lean
lean: TopologyByExample.PowerRows.not_countablyCompact
---
## Statement

The row space $X_M$ is not countably compact.

## Proof

The row space has at most $\aleph_1$ points and the ambient cube has
more, so the [dense row space](density.md) is not closed. Hence it is
not compact. It is [hereditarily Lindelöf](../../../spaces/wide-lindelof/hereditarily-lindelof.md)
by the two row conditions. Countable compactness would therefore give
compactness, by taking a countable subcover and then a finite one.
$\blacksquare$
