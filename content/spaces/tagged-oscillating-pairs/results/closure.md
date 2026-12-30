---
name: Pulling back closures of open sets
order: 2
status: lean
lean: TopologyByExample.SplitRows.closure_preimage
---
## Statement

For every open set $U\subseteq Y$, the projection $p:T\to Y$
satisfies $p^{-1}(\overline U)=\overline{p^{-1}(U)}$.

## Proof

An open set $W\subseteq Y$ missing one side is countable.
Indeed, in a cylinder inside $W$, all row indices are bounded by
a common countable ordinal above its finitely many columns. A later
row would bring its partner into the same cylinder. Thus each such
cylinder is countable, and [hereditary Lindelöfness](../../oscillating-pairs/hereditarily-lindelof.md)
gives a countable subcover.

Let $p(x)\in\overline U$. A basic neighbourhood of $x$ fixes its
side and requires its row to belong to some open neighbourhood $V$
of $p(x)$. If $V\cap U$ meets that side, the neighbourhood meets
$p^{-1}(U)$. Otherwise $V\cap U$ is countable and therefore
[closed in $Y$](../../oscillating-pairs/countable-sets-closed.md).
It contains $p(x)$ since $p(x)\in\overline{V\cap U}$, contradicting
the absence of that side. This proves one inclusion, and continuity
gives the other. $\blacksquare$
