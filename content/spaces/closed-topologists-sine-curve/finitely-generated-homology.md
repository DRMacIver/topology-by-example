---
value: true
status: lean
lean: TopologyByExample.SatW1SineCurve.closedSineCurve_finitelyGeneratedHomologySpace
---
Consider the continuous bijection $f : (0, 1] \sqcup [-1, 1] \to \overline{S}$ sending $x \in (0, 1]$
to $(x, \sin(1/x)) \in G$ and $y \in [-1, 1]$ to $(0, y) \in L$. Every standard simplex $\Delta^n$
is path connected, so any singular $n$-simplex $\sigma : \Delta^n \to \overline{S}$ maps into a
single [path component of $\overline{S}$](results/path-components.md), either $G$ or $L$. On each
component the inverse of $f$ is continuous (projection onto the first coordinate on $G$, and onto
the second coordinate on $L$), so $\sigma$ lifts uniquely to a continuous map
$\Delta^n \to (0, 1] \sqcup [-1, 1]$.

Hence $f$ induces a bijection on singular $n$-simplices for every $n \ge 0$, an isomorphism of
singular chain complexes, and therefore isomorphisms
$H_n((0, 1] \sqcup [-1, 1]; \mathbb{Z}) \cong H_n(\overline{S}; \mathbb{Z})$ in every degree. Both
$(0, 1]$ and $[-1, 1]$ are convex and hence contractible, so each has finitely generated total
homology (being [acyclic](../../theorems/contractible-implies-acyclic.md) and therefore having
[finitely generated total homology](../../theorems/acyclic-implies-finitely-generated-homology.md)).
By [the sum theorem for finitely generated total homology](../../theorems/sum-finitely-generated-homology.md),
$(0, 1] \sqcup [-1, 1]$ has finitely generated total homology, and hence so does $\overline{S}$.
$\blacksquare$
