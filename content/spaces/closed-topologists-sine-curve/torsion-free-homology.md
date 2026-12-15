---
value: true
status: lean
lean: TopologyByExample.SatW1SineCurve.closedSineCurve_torsionFreeHomologySpace
---
The continuous bijection $f : (0, 1] \sqcup [-1, 1] \to \overline{S}$ sending $x \in (0, 1]$ to
$(x, \sin(1/x)) \in G$ and $y \in [-1, 1]$ to $(0, y) \in L$ induces a bijection on singular
$n$-simplices in every degree $n \ge 0$, because every standard simplex $\Delta^n$ is path
connected and therefore maps into a single [path component](results/path-components.md) $G$ or $L$,
on each of which $f^{-1}$ is continuous. Consequently $f$ induces isomorphisms
$H_n((0, 1] \sqcup [-1, 1]; \mathbb{Z}) \cong H_n(\overline{S}; \mathbb{Z})$ for all $n \ge 0$.

Each summand $(0, 1]$ and $[-1, 1]$ is convex and hence contractible, so it is
[acyclic](../../theorems/contractible-implies-acyclic.md) and therefore has
[torsion-free homology](../../theorems/acyclic-implies-torsion-free-homology.md). By
[the sum theorem for torsion-free homology](../../theorems/sum-torsion-free-homology.md),
$(0, 1] \sqcup [-1, 1]$ has torsion-free homology, and hence so does $\overline{S}$. $\blacksquare$
