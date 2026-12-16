---
name: Connectedness of an ultrafilter attachment
kind: general
status: lean
lean: TopologyByExample.UltrafilterAttachment.connected_iff
concerns:
  operators: [ultrafilter-attachment]
  properties: [connected]
---
## Statement

For any ultrafilter $\mathcal F$ on $A$, the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
$U_{\mathcal F}(X,K)$ is [connected](../properties/connected.md)
if and only if $K$ meets every nonempty clopen subset of $X$.

## Proof

A nonempty clopen subset of $X$ missing $K$ remains open in the
attachment. It is also closed since
[$X$ is closed](ultrafilter-attachment-closed-base.md), and it misses
the nonempty core $A$.

Conversely, suppose $K$ meets every nonempty clopen subset of $X$.
Any nonempty clopen set in the attachment either meets $A$ or has
nonempty clopen trace on $X$ and hence meets $K$. In either case its
trace on $A$ belongs to $\mathcal F$. Two such traces must intersect,
so there is no separation. $\blacksquare$
