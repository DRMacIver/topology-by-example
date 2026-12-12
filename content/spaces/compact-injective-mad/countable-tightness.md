---
value: true
status: lean
lean: TopologyByExample.InjectiveMAD.countablyTightSpace
---
Call a block active for $S\subseteq X$ if it meets $S$ infinitely. For compact $K\subseteq X$ all active labels belong to $K$ by [closedness](kc-space.md). There are at most countably many since [compact subsets are countable](sequential.md) by the countable open neighbourhoods. If the active blocks were countably infinite, enumerate them and choose a point of $K$ in each block outside all earlier blocks, which is possible by almost disjointness. These points are distinct. The selection meets every active block finitely, contradicting maximality.

Conversely, if only finitely many blocks are active for $S$, their union covers all but finitely many points of $S$ by maximality. Adding the labels and the finite exceptions gives a closed compact superset in $X$. Thus infinity is in the closure of $S$ precisely when infinitely many blocks are active. In that case the intersections with countably many of them supply a countable witness. Within $X$ use sequentiality. $\blacksquare$
