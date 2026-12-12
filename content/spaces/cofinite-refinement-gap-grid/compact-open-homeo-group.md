---
value: false
status: lean
lean: TopologyByExample.Spaces.GapGrid.refined_not_cog
---
The [translations](abelian-homeomorphism-group.md) $f_n(i,j)=(i+n,j)$,
for $n\in\mathbb N$, converge to the identity in the compact-open topology.
Indeed, let $K$ be compact and $U$ open with $K\subseteq U$. Finitely many
upper cones based at points of $K$ cover $K$. Each cone has just finitely
many points outside $U$. Its image under $f_n$ stays in that cone and
eventually misses all those points, since the lower bound on the first
coordinate increases by $n$. Thus $f_n[K]\subseteq U$ eventually.

For $n>0$ the inverse sends the origin outside its upper cone. The
compact-open neighbourhood requiring the origin to map into this cone
therefore witnesses discontinuity of inversion. $\blacksquare$
