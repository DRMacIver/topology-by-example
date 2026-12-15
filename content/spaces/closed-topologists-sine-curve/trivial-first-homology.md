---
value: true
status: lean
lean: TopologyByExample.SatW1SineCurve.closedSineCurve_trivialFirstHomologySpace
---
The continuous bijection $f : (0, 1] \sqcup [-1, 1] \to \overline{S}$ sending $x \in (0, 1]$ to
$(x, \sin(1/x)) \in G$ and $y \in [-1, 1]$ to $(0, y) \in L$ induces a bijection on singular
$n$-simplices for every $n \ge 0$, since every standard simplex $\Delta^n$ is path connected and
maps into one of the two [path components](results/path-components.md) $G$ or $L$, on each of which
$f^{-1}$ is continuous. Thus
$H_1(\overline{S}; \mathbb{Z}) \cong H_1((0, 1] \sqcup [-1, 1]; \mathbb{Z})$.

Each summand $(0, 1]$ and $[-1, 1]$ is contractible, hence
[acyclic](../../theorems/contractible-implies-acyclic.md) and has
[trivial first homology](../../theorems/acyclic-implies-trivial-first-homology.md). By
[the sum theorem for trivial first homology](../../theorems/sum-trivial-first-homology.md),
$H_1((0, 1] \sqcup [-1, 1]; \mathbb{Z}) = 0$, so $H_1(\overline{S}; \mathbb{Z}) = 0$.
$\blacksquare$
