---
name: 'Attaching an ultrafilter on $\mathbb N$ preserves anticompactness'
kind: general
concerns: {properties: [anticompact]}
status: lean
lean: TopologyByExample.UltrafilterAttachment.anticompact
---
## Statement

Let $\mathcal U$ be an ultrafilter on $\mathbb N$, and let $E$ be the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
$U_{\mathcal U}(X,K)$ for a marked subset $K$ of a space $X$. If $X$ is
[anticompact](../properties/anticompact.md), then so is $E$.

## Proof

Let $S$ be a compact subset of $E$. Its trace on the
[closed copy of $X$](ultrafilter-attachment-closed-base.md) is compact,
hence finite.

Collapse $X$ to $0$ and fix each point of $\mathbb N$. Give $\mathbb N$
the topology whose nonempty open sets are the members of $\mathcal U$.
The map is continuous. Indeed, the inverse image of a nonempty open set
has large trace on $\mathbb N$, and its trace on $X$ is either empty or
all of $X$.

The image $T$ of $S$ is therefore compact in this topology. If $T$ were
infinite, it would contain two disjoint infinite sets, one of which
would be an infinite set $B\notin\mathcal U$. The sets
$\{b\}\cup(\mathbb N\setminus B)$ for $b\in B$ are open and cover
$\mathbb N$, but each contains only one point of $B$. Thus no finite
subfamily covers $T$, a contradiction. So $S$ has finite trace on
$\mathbb N$ as well. $\blacksquare$
