---
value: true
status: lean
lean: TopologyByExample.UltraHeights.markovK
---
Index the turns by the pairs $(n,r)$ with $n\in\mathbb N$ and
$r\in\mathbb Q\cap(0,1)$. At turn $(n,r)$ consider a tuple in $H^n$.
Choose a surviving point above height $r$ over each coordinate and
a member of the current $k$-cover containing these finitely many points.
By the product and lower-ray topologies, the same member contains
every point below height $r$ over the coordinates of any tuple in
a neighbourhood of the given tuple. Compactness of $H^n$ gives
finitely many such neighbourhoods covering $H^n$. Take the corresponding
members of the cover, fixing the choices for each turn and current cover.

Every compact set [projects to finitely many points](results/finite-projection.md),
say $n$ of them, and its heights are bounded above by some rational
$r<1$, strictly, since the rays with such endpoints form an open cover.
The reply at $(n,r)$ therefore includes a member containing the whole
compact set. $\blacksquare$
