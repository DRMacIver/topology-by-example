---
value: false
status: lean
lean: TopologyByExample.IntervalLongRay.not_stronglyLocallyHomogeneousSpace
---
Let $B<A$ in $X$. Suppose that $U$ is an open set with $A\in U\subseteq{\downarrow}A$ on which the
homeomorphisms that fix all points outside $U$ act transitively. Then $U={\downarrow}A$ and $B\in U$, so there is such a
homeomorphism $F$ with $F(A)=B$. Let $C=F^{-1}(A)$. If $C\notin U$, then $F(C)=C$, so $C=A\in U$, a
contradiction. So $C\in U$, that is, $C\le A$. As [$F$ preserves the order](index.md), $A=F(C)\le F(A)=B$,
which contradicts $B<A$. $\blacksquare$
