---
value: false
status: lean
lean: TopologyByExample.GapFilter.FiniteChoice.not_omegaChooseGroupable
---
The open sets $U_i=\{A\in\mathcal F:i\in A\}$ form an $\omega$-cover.
Indeed the filter contains the sets $\mathbb N\setminus\{i\}$,
so the $U_i$ are proper and pairwise distinct, and any finite
intersection of filter members is nonempty.

For any proposed grouping of a subcover, choose for each $n$ a
block numbered at least $n$ avoiding the finitely many $U_i$ with
$i<n$. This is possible by disjointness. Let $f(n)$ be the largest
index occurring in this block. By the gap property some $A\in\mathcal F$
misses $[n,f(n)]$ for arbitrarily large $n$. The corresponding blocks
miss the point $A$, contradicting groupability. $\blacksquare$
