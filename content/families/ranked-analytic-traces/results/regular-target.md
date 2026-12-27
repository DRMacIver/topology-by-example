---
name: 'Continuous maps to regular spaces'
order: 15
status: lean
lean: TopologyByExample.RankedTrace.descend
---
## Statement

Every continuous map from $L(r)$ to a regular space is continuous
for the ordinary topology of the line.

## Proof

For each basic patch $U\setminus N$ its closure in the extension
contains $U$. Indeed at any point of $U$ the intersection with
a second patch contains a nonempty ordinary open set by
[nowhere denseness](nowhere.md).

Given a neighbourhood of the image of a point, take a smaller closed
neighbourhood inside it. Its preimage contains a patch at the point
and is closed, so it contains the full ordinary open part of that patch. $\blacksquare$
