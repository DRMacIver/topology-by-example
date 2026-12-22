---
name: Biconnectedness of an ultrafilter attachment
kind: general
status: lean
lean: TopologyByExample.UltrafilterAttachment.biconnected_iff
concerns:
  operators: [ultrafilter-attachment]
  properties: [biconnected, totally-disconnected]
---
## Statement

Let $\mathcal F$ be an ultrafilter on a set $A$ with at least two points.
The [ultrafilter attachment](../operators/ultrafilter-attachment.md)
$U_{\mathcal F}(X,K)$ is [biconnected](../properties/biconnected.md)
if and only if $X$ is [totally disconnected](../properties/totally-disconnected.md)
and $K$ meets every nonempty clopen subset of $X$.

## Proof

The condition on $K$ is equivalent to
[connectedness](ultrafilter-attachment-connected.md).
Any two nonempty relatively open subsets of $A$ meet, since both
belong to $\mathcal F$. Thus $A$ is connected. In a biconnected
space [every connected subset disjoint from $A$ has at most one point](disjoint-connected-subsets-of-biconnected.md).
This applies to the connected subsets of the
[copy of $X$](ultrafilter-attachment-closed-base.md).

Conversely, assume both conditions. Let $S$ be a connected subset
whose trace $B=S\cap A$ does not belong to $\mathcal F$. If $B$ is
empty then $S\subseteq X$, so $S$ has at most one point. Otherwise
fix $a\in B$. The set $(A\setminus B)\cup\{a\}$ and the complement
of $\{a\}$ in the attachment are both open, since their core traces
contain $A\setminus B\in\mathcal F$. Their traces on $S$ separate
$a$ from all other points, so $S=\{a\}$.

Thus every connected subset with at least two points has large core
trace. Any two of these traces meet, precluding a partition into two
such connected sets. $\blacksquare$
