---
name: Compact totally separated neighbourhoods in ordered pair extensions
kind: general
concerns: {properties: [compact, zero-dimensional, t2, locally-hausdorff]}
status: lean
lean: TopologyByExample.OrderedCantorPairs.Extension.compact_open_charts
---
## Statement

Let $X$ be compact, zero-dimensional and Hausdorff. Every point of its [ordered pair extension](ordered-pair-extension.md) belongs to a compact open totally separated subspace.

## Proof

For an old point take $X$ itself. For a new point $p_{ab}$ take
$$
P_{ab}=(X\setminus\{a,b\})\cup\{p_{ab}\}.
$$
This is open and is the image of $X$ under the map replacing both endpoints by $p_{ab}$ and fixing the other points. The map is continuous, since a neighbourhood of $p_{ab}$ contains punctured neighbourhoods of both endpoints. Hence $P_{ab}$ is compact.

Of any two different points in $P_{ab}$ at least one is old. Choose a clopen neighbourhood of that point in $X$ omitting both endpoints and the other point if it is old. This set is clopen in $P_{ab}$, since its complement in $X$ supplies neighbourhoods of both endpoints. $\blacksquare$
