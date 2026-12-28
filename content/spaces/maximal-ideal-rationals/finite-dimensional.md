---
value: false
status: lean
lean: TopologyByExample.MaximalIdealRationals.not_finiteDimensional
---
Fix $k\ge 2$. For $1\le i\le k$ put
$$
U_i=\mathbb Q\setminus\bigcup_{\substack{1\le j\le k\\ j\ne i}} D_j.
$$
The deleted sets lie in $\mathbb Q\setminus D_0$ and hence in
$\mathcal M$, so the $U_i$ are open in the refinement. They cover
the space since the $D_j$ are pairwise disjoint.

In any open shrinking $V_i\subseteq U_i$ still covering the space,
$V_i$ must contain $D_i$. Every nonempty open set has
[closure meeting $D_i$](quasi-regular.md), so it meets $V_i$.
Thus the $V_i$ are dense open sets, and a point of their intersection
belongs to all $k$ of them. There is no finite bound on the required
multiplicity. $\blacksquare$
