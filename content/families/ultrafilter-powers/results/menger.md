---
name: 'A free Menger ultrafilter when $\mathfrak d=\mathfrak c$'
order: 12
status: lean
lean: TopologyByExample.Canjar.exists_menger
references:
  - source: haberl-szewczak-zdomskyy-2025-menger
    locator: 'p. 17, before Corollary 5.5'
    note: 'The existence assertion, obtained there using Mathias forcing.'
  - source: chodounsky-repovs-zdomskyy-2015-mathias
    locator: 'Theorem 1.1, p. 1'
    note: 'The connection between Menger filters and Mathias forcing. The proof here uses compactness and domination directly.'
---
## Statement

If the dominating number $\mathfrak d$ equals $\mathfrak c$, then
there exists a free Menger ultrafilter on $\mathbb N$.

## Proof

In Cantor space $C=2^{\mathbb N}$ list all arrays of closed sets
$(V_{i,j})_{i,j\in\mathbb N}$ decreasing in $j$. There are at most
$\mathfrak c$ arrays, since a countable base codes each closed set
by a subset of $\mathbb N$.

Starting from the empty collection, add a compact set $K$ for each
array in turn by the [extension lemma](extend.md). Use the initial
ordinal of $\mathfrak c$ so that each stage sees fewer than
$\mathfrak d$ earlier compact sets. Their union stays centred at
limits, since any finite list of entries appeared by a single earlier
stage. Extend the final union with the cofinite sets to a free
ultrafilter $p$.

For each cover in a sequence of open covers of $p$, take a countable
subcover and write its members as traces of opens $U_{i,j}$ in $C$,
allowing repetitions. This uses second countability of $C$. Apply
the construction to the array
$$
 V_{i,j}=\{A\subseteq\mathbb N:\mathbb N\setminus A
               \notin\textstyle\bigcup_{k\le j} U_{i,k}\}.
$$
The first alternative in the lemma would give a member of $p$
missed by an entire cover. In the second, take the first $g(i)+1$
members of each subcover. If they miss $A\in p$, then
$\mathbb N\setminus A\in\bigcap_i V_{i,g(i)}\subseteq K\subseteq p$,
a contradiction. $\blacksquare$
