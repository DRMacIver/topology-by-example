---
name: A first move on an ultrafilter extension
kind: general
concerns: {properties: [strategically-rothberger]}
status: lean
lean: TopologyByExample.UltrafilterClosedExtension.strategic
---
## Statement

Let $E$ be the [ultrafilter attachment](../operators/ultrafilter-attachment.md)
to a space $X$ with all of $X$ marked, using an ultrafilter
$\mathcal U$ on $\mathbb N$. Suppose some $p\in X$ has only cocountable
neighbourhoods. Then $E$ is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

The first move covers $p$. The chosen open set misses only
countably many points of $X$ and there are only countably many
added points. Cover the remaining points one per inning. $\blacksquare$
