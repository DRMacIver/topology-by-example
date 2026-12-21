---
value: false
status: lean
lean: TopologyByExample.CrossPower.betaNat_not_hasNontrivialConvergentSequence
---
Suppose $f_n\to f$. At each coordinate the values converge
in $B$ by [continuity of evaluation](t2.md), so take only finitely many
values. Indeed, an infinite range would give a convergent subsequence
of distinct points. In a Hausdorff space one can pass to a further
subsequence in pairwise disjoint open neighbourhoods by successively
separating a term from the limit. The unions for even and odd indices
would then be disjoint open sets whose closures meet at the limit,
contrary to [extremal disconnectedness](../stone-cech-naturals/extremally-disconnected.md).

Thus the inverse image of $\{f_n:n\in\mathbb N\}\setminus\{f\}$
along any coordinate line is finite and hence closed. Thus the range with $f$ removed is
closed in $X$ and misses $f$, so $f_n=f$ eventually. $\blacksquare$
