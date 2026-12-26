---
name: A mark obstructing cozero complementation
kind: general
status: lean
lean: TopologyByExample.UltrafilterAttachment.not_cozeroComplemented
concerns:
  operators: [ultrafilter-attachment]
  properties: [cozero-complemented]
---
## Statement

Let $K\subseteq X$ and suppose a
[cozero set](../glossary/zero-and-cozero-sets.md) $U$ in $X$ misses $K$
but its closure meets $K$. For any ultrafilter $\mathcal F$ on $A$ the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
$U_{\mathcal F}(X,K)$ is not
[cozero complemented](../properties/cozero-complemented.md).

## Proof

The set $U$ [remains cozero](ultrafilter-attachment-cozero-extension.md).
A cozero set $V$ making $U\cup V$ dense would have to meet the nonempty
open core $A$. It would therefore contain all of $K$, since
[continuous real functions are constant on $A\cup K$](ultrafilter-attachment-real-values.md).
Then $V\cap X$ would be an open neighbourhood of a point of
$K\cap\overline U$ in $X$, so $V$ could not be disjoint from $U$.
$\blacksquare$
