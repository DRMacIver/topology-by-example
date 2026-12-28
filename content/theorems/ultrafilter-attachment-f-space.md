---
name: Ultrafilter attachments to F-spaces
kind: general
status: lean
lean: TopologyByExample.UltrafilterAttachment.fSpace
concerns:
  operators: [ultrafilter-attachment]
  properties: [f-space]
---
## Statement

If $X$ is an [F-space](../properties/f-space.md), then for every
ultrafilter $\mathcal F$ on $A$ and every marked set $K\subseteq X$
the [ultrafilter attachment](../operators/ultrafilter-attachment.md)
$U_{\mathcal F}(X,K)$ is an F-space.

## Proof

Each cozero set meeting the core $A$ contains $A\cup K$, since
[continuous real functions are constant there](ultrafilter-attachment-real-values.md).
As $A$ is open, the closures of two disjoint cozero sets cannot meet in $A$.

Suppose $x\in X$ lies in the closure of a cozero set $U$ of the attachment.
Given an open neighbourhood $W$ of $x$ in $X$, adjoin $A$ to $W$ if
$W$ meets $K$, and otherwise leave $W$ unchanged. This gives an open
neighbourhood of $x$ in the attachment, so it meets $U$. If it meets
$U$ in the core, every point of $W\cap K$ belongs to $U$, and this
intersection is nonempty. Thus $W$ always meets $U\cap X$.

Hence $x$ is in the closure in $X$ of the cozero set $U\cap X$.
Two disjoint cozero sets have disjoint traces on $X$, so their closures
cannot meet in $X$ either. $\blacksquare$
