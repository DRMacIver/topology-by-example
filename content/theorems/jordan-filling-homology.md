---
name: 'First homology detects unfilled Jordan curves'
kind: general
concerns: {properties: [trivial-first-homology, torsion-free-homology]}
status: lean
lean: TopologyByExample.fillsJordanCurves_iff_subsingleton_firstHomology
---
## Statement

For a plane set $S$ and any nonzero commutative ring $R$,
$$
 H_1(S;R)=0\quad\Longleftrightarrow\quad
 S\text{ fills its Jordan curves}.
$$

## Proof

If there is a [circle retract](jordan-filling-retract.md), functoriality
makes $H_1(S^1;R)\cong R$ a direct summand of $H_1(S;R)$.

Conversely suppose every Jordan curve in $S$ is filled. All positive
[homotopy groups vanish](jordan-filling-homotopy.md), including those
of each path component, since a based homotopy starting in the
component stays there. This kills all positive singular homology
with arbitrary commutative coefficients. Here are details which
avoid any local assumptions on $S$.

Choose a vertex in each path component. Cone singular simplices to
the chosen vertex of their component, inductively on dimension.
First choose paths from the vertex to all points. To cone an
$n$-simplex for $n\ge1$, use the simplex and the previously chosen
cones on its faces as boundary data on an $(n+1)$-simplex. These
agree on common faces by construction. They extend since the
corresponding sphere map contracts. Thus, with the new vertex first,
the cone operator $C$ on chains satisfies
$\partial C+C\partial=1$ in positive degrees by the alternating
boundary formula. Every positive cycle bounds. $\blacksquare$
