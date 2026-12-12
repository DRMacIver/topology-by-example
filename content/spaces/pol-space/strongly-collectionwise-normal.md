---
value: true
status: lean
lean: TopologyByExample.Pol.strongCollectionwise
---
Let $R$ be a neighbourhood of the diagonal. Call $U$ good if $U\times U\subseteq R$. For a finite sequence $p$ write $[p]$ for the clopen cylinder of all extensions of $p$. The sets $B_\xi$ are clopen too, since a coordinate at least $\xi$ witnesses nonmembership. The sets $[p]\cap B_\xi$ form a base, as finite restrictions on coordinates can be refined to restrictions on an initial segment and every sequence is bounded below $\omega_1$.

For each $p$ choose a sequence of good clopen subsets of $[p]$ covering all the good sets $[p]\cap B_\xi$. If the ordinals $\xi$ giving good sets are bounded, list those sets, adding empty sets as needed. Otherwise $[p]$ itself is good, since any two of its points belong together to one of those good sets.

For each pair $(k,n)$ take the $n$th chosen set for every prefix of length $k$. These sets are disjoint and their union is clopen, since the cylinders of length $k$ form an open partition. Enumerate the pairs and remove from each set the unions belonging to earlier pairs. This gives a disjoint open cover, since each point lies in a good basic neighbourhood. The relation of belonging to the same piece is a neighbourhood of the diagonal, is contained in $R$ and equals its own relational square. $\blacksquare$
