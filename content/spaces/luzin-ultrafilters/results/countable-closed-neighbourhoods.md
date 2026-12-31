---
name: Clopen Lindelöf neighbourhoods of countable closed sets
order: 2
status: lean
lean: TopologyByExample.LuzinUltrafilters.clopen_lindelof_of_countable_closed
---
## Statement

Each countable closed subset of [$X$](../index.md) lies in a
clopen [Lindelöf](../../../properties/lindelof.md) subspace.

## Proof

Let $C$ be closed and countable. Its principal points form an open
set, whose closure $L$ in $X$ is
[clopen](../extremally-disconnected.md). Since $L\subseteq C$,
it is countable.

For each $p\in C\setminus L$ choose a trace belonging to $p$.
The set $J$ of indices chosen is countable. By
[separation of countable subfamilies](../../luzin-traces/pseudonormal.md)
there is a set $B\subseteq\mathbb N$ such that $A_i\setminus B$ is
finite for $i\in J$ and $A_i\cap B$ is finite for $i\notin J$.

A free ultrafilter contains no finite set. Thus every
$p\in C\setminus L$ contains $B$, since it contains $A_i$ for some
$i\in J$. Conversely, a free ultrafilter in $H=X\cap\widehat B$
can contain a trace only if its index lies in $J$. Hence
$$
C\setminus L\subseteq H\subseteq P\cup\bigcup_{i\in J}\widehat{A_i}.
$$
The space on the right is Lindelöf, being a countable union of
singletons and [compact trace pieces](trace-pieces.md).
The set $H$ is clopen in $X$, so it is closed in that Lindelöf
space and is itself Lindelöf. Now $L\cup H$ is a clopen Lindelöf
neighbourhood of $C$. $\blacksquare$
