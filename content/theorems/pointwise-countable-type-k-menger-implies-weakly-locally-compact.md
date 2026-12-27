---
name: Compact neighbourhoods from pointwise countable type and $k$-Menger selection
kind: implication
hypotheses: [pointwise-countable-type, k-menger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.PointwiseCountableType.weaklyLocallyCompact
---
## Statement

Every [$k$-Menger](../properties/k-menger.md) space
[of pointwise countable type](../properties/pointwise-countable-type.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

For each point $x$ choose a compact set $K$ containing it with a
countable outer base. Asking in turn for a point in each member of the
base forces the replies to meet every open neighbourhood of $K$.
The [compact-target argument](compact-neighbourhood-game-hemicompact.md)
for $k$-Menger spaces gives a compact neighbourhood of $x$. $\blacksquare$
