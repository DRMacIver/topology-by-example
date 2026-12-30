---
name: 'An ultrafilter attachment with countable core to a totally disconnected space has a countable dispersion set'
kind: general
concerns: {properties: [has-countable-dispersion-set, totally-disconnected]}
status: lean
lean: TopologyByExample.UltrafilterAttachment.countable_dispersion
---
## Statement

Let $\mathcal F$ be an ultrafilter on a countable set, and let $K$ be a
marked subset of a [totally disconnected](../properties/totally-disconnected.md)
space $X$. The
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
$U_{\mathcal F}(X,K)$ has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Delete the countable core. The remaining subspace
is [homeomorphic to $X$](ultrafilter-attachment-closed-base.md). $\blacksquare$
