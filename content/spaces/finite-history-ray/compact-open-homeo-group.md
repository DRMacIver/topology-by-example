---
value: true
status: lean
lean: TopologyByExample.FiniteHistoryRay.compactOpen
lean_proof: 'TopologyByExample.FiniteHistoryRay.compactOpen (L := ℚ)'
---
Every homeomorphism preserves the [order](t0.md). At any point $x$ of
height $t$, choose two extensions $y,z$ recording different values at
$t$. Any $u\in C(y)$ and $v\in C(z)$ have greatest lower bound $x$,
since a common predecessor of greater height would have to record both
values. For a given homeomorphism $g$, the compact-open conditions
$f(u)\in g[C(y)]$ and $f(v)\in g[C(z)]$ thus force $f(x)=g(x)$.

Conversely, suppose $g[K]\subseteq U$ with $K$ compact and $U$ open.
Each point of $K$ lies in a cone rooted in $g^{-1}[U]$. Indeed, take a
basic cone inside $g^{-1}[U]$ containing the point and truncate its
history at a height strictly between that of the root and its own.
Finitely many of the resulting cones cover $K$. Agreement with $g$ at
their roots suffices to send $K$ into the upper set $U$.

The compact-open topology is therefore the topology of agreement on
finite sets. To prescribe a composite on a finite set, prescribe the
first map there and the second on its image. To prescribe an inverse
on a finite set, prescribe the original map on its preimage. These
conditions give continuity of both operations. $\blacksquare$
