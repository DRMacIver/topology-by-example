---
name: The original space is closed in its ultrafilter attachment
kind: general
status: lean
lean: TopologyByExample.UltrafilterAttachment.isClosedEmbedding_base
concerns:
  operators: [ultrafilter-attachment]
---
## Statement

For any ultrafilter $\mathcal F$ on $A$ and any marked set $K\subseteq X$,
the inclusion of $X$ into the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
$U_{\mathcal F}(X,K)$ is a closed embedding.

## Proof

The complement $A$ is open since $A\in\mathcal F$.
Every open set of the attachment has open trace on $X$, and every open
set $V$ of $X$ is the trace of the open set $A\cup V$. $\blacksquare$
