---
name: Compact subsets of an ultrafilter extension
kind: general
concerns: {properties: [anticompact]}
status: lean
lean: TopologyByExample.UltrafilterClosedExtension.anticompact
---
## Statement

Let $E$ be the [ultrafilter attachment](../operators/ultrafilter-attachment.md)
to a space $X$ with all of $X$ marked, using an ultrafilter
$\mathcal U$ on $\mathbb N$. If $X$ is [anticompact](../properties/anticompact.md),
then $E$ is anticompact.

## Proof

Let $K$ be a compact subset of $E$. Its trace on the closed
copy of $X$ is compact, hence finite.

Collapse $X$ to $0$ and fix each point of $\mathbb N$. This gives a
continuous map to $\mathbb N$ with the ultrafilter topology. Indeed,
the inverse image of a nonempty open set has large trace on
$\mathbb N$ and its trace on $X$ is either empty or all of $X$.
The image of $K$ is finite, since the ultrafilter topology is
[anticompact](../spaces/free-ultrafilter-topology/anticompact.md)
for a free ultrafilter. For a principal ultrafilter every set containing
its distinguished point is open, so the pairs containing that point
give an open cover with no finite subcover of any infinite set.
Thus $K$ also has finite trace on $\mathbb N$. $\blacksquare$
