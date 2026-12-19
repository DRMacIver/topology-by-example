---
value: false
status: lean
lean: TopologyByExample.SaturatedRationalGrid.not_group
---
Suppose $S$ carried a compatible group operation. Let $K$ be the
horizontal segment from $(0,0)$ to $(1,0)$ and choose a
[basic square](second-countable.md) containing the first endpoint
with the second endpoint outside its closure. Its boundary $F$ lies
in the rational grid and is compact.

For every $t$ sufficiently close to the group identity, the two
translated endpoints still lie inside the square and outside its
closure respectively. Hence $tK$ meets $F$ by connectedness.
It follows that $FK^{-1}$ is a compact neighbourhood of the identity,
contrary to [nowhere local compactness](nowhere-locally-compact.md).
$\blacksquare$
