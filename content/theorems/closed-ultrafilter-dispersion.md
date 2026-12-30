---
name: A countable dispersion set in an ultrafilter extension
kind: general
concerns: {properties: [has-countable-dispersion-set, totally-disconnected]}
status: lean
lean: TopologyByExample.UltrafilterClosedExtension.countable_dispersion
---
## Statement

Let $E$ be the [ultrafilter attachment](../operators/ultrafilter-attachment.md)
to a space $X$ with all of $X$ marked, using an ultrafilter
$\mathcal U$ on $\mathbb N$. If $X$ is totally disconnected, $E$ has
a [countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Delete the countable open part $\mathbb N$. The remaining subspace
is homeomorphic to $X$. $\blacksquare$
