---
name: 'An ultrafilter attachment with countable core is strategically Rothberger if some point has only cocountable neighbourhoods'
kind: general
concerns: {properties: [strategically-rothberger]}
status: lean
lean: TopologyByExample.UltrafilterAttachment.strategic
---
## Statement

Let $\mathcal F$ be an ultrafilter on a countable set, and let $K$ be a
marked subset of a space $X$. Suppose every neighbourhood of some point
$p\in X$ has countable complement in $X$. Then the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
$U_{\mathcal F}(X,K)$ is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

The first move covers $p$. The chosen open set misses only
countably many points of $X$ and there are only countably many
points in the core. Cover the remaining points one per inning. $\blacksquare$
