---
name: 'The dense subsets'
order: 6
status: lean
lean: TopologyByExample.RankedTrace.dense_iff
---
## Statement

A subset of $L(r)$ is dense if and only if it is dense in the
ordinary line.

## Proof

*From ordinary density.* Every nonempty open set contains a
nonempty basic set. The finite union of the full copies involved
in its deletions is [closed and nowhere dense](nowhere.md).
Removing that union from the ordinary open part leaves a nonempty
ordinary open subset of the basic set.

*From density in the extension.* Every ordinary open set is open
in $L(r)$. $\blacksquare$
