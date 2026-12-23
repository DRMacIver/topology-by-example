---
property: cardinality-less-than-c
when: [power]
value: false
status: lean
lean: TopologyByExample.HiddenValues.Swap.mk_power
lean_proof: "fun h ↦ ((Cardinal.cantor Cardinal.continuum).trans_eq (TopologyByExample.HiddenValues.Swap.mk_power h_power).symm).not_gt h"
---
Suppose that $|I|^{\aleph_0}=|I|\ge\mathfrak c$. This holds for $|I|=\mathfrak c$ and for $|I|=2^{\mathfrak c}$. A point is determined by its root values, by a countable set $A\subseteq T$ outside which it is regular, and by its pairs at the elements of $A$. Since $|T|=|I|$, there are at most $\mathfrak c\cdot|I|^{\aleph_0}\cdot\mathfrak c^{\aleph_0}=|I|$ points in $X$. For $i\in I$ let $z_i$ be the point with root values $0,0$ that has the pair $(0,\mathbf 1)$ at the sequence $(i)$ of length one and is regular at all other elements of $T$. For $j\ne i$ the pair of $z_j$ at $(i)$ is $(0,0)$. So the points $z_i$ are different, and $|X|=|I|$. Orbits have at most two points, so the number of orbits is also $|I|$. For $|I|=2^{\mathfrak c}$ this number is $2^{\mathfrak c}\ge\mathfrak c$. $\blacksquare$
