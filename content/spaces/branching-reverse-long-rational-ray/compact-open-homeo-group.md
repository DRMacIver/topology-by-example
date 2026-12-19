---
value: true
status: lean
lean: TopologyByExample.BranchingRay.compactOpen
lean_proof: 'TopologyByExample.BranchingRay.compactOpen (L := TopologyByExample.BranchingRay.Long)'
---
Homeomorphisms preserve the order by its
[neighbourhood characterisation](t0.md). Fix $x$ of height $t$
and choose $y,z>x$ with different histories at $t$. For any
$u\in C(y)$ and $v\in C(z)$ the greatest lower bound of $u,v$
is $x$. Indeed, a common predecessor of height greater than $t$
would have to record both histories at $t$.

Given a homeomorphism $g$, require $f(u)\in g[C(y)]$ and
$f(v)\in g[C(z)]$. These two compact-open tests force $f(x)=g(x)$
by preservation of the greatest lower bound. Conversely, suppose
$g[K]\subseteq U$ with $K$ compact and $U$ open. Cover $K$ by
cones rooted in $g^{-1}[U]$, using an intermediate height between
each point and the root of a basic neighbourhood inside $g^{-1}[U]$.
Take a finite subcover. Agreement with $g$ on its roots suffices
to send $K$ into $U$, since $U$ is an upper set.

The compact-open topology is therefore the topology of agreement
on finite sets. Agreement of $f$ with $g$ on $g^{-1}[F]$ ensures
agreement of their inverses on $F$. To prescribe a composite on $F$,
prescribe the first map on $F$ and the second on its image. $\blacksquare$
