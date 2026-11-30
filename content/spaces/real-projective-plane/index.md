---
name: Real projective plane
aliases: ['$\mathbb{R}P^2$', projective plane]
cross_ids:
  pi-base: S000168
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.RealProjectivePlane.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.RealProjectivePlane.nontrivial}
lean:
  type: TopologyByExample.RealProjectivePlane
  module: TopologyByExample.Spaces.RealProjectivePlane
forms:
  subject: the real projective plane
---
## Definition

Let $E = \mathbb{R}^3 \setminus \{0\}$ be the set of nonzero vectors of Euclidean space, with the
Euclidean topology. Call $v, w \in E$ *equivalent* if $v = a w$ for some real number $a \ne 0$; the
equivalence class of $v$ is the line through the origin spanned by $v$, with the origin removed, and
is written $[v]$. The **real projective plane** $\mathbb{R}P^2$ is the set of these classes, that is,
the set of lines through the origin of $\mathbb{R}^3$, with the quotient topology: a set
$U \subseteq \mathbb{R}P^2$ is open exactly when $\{v \in E : [v] \in U\}$ is open in $E$.

The quotient map $v \mapsto [v]$ is open: if $V \subseteq E$ is open, the set of vectors equivalent
to a point of $V$ is the union of the open sets $aV$, $a \ne 0$.

The *projection matrix* of a line $[v]$ is the matrix $P(v) = v v^{\mathsf{T}} / |v|^2$, with entries
$v_i v_j / |v|^2$; it is the matrix of orthogonal projection onto the line, and does not change when
$v$ is replaced by $a v$. The map $[v] \mapsto P(v)$ is continuous, since its composite with the
quotient map is, and injective: if $P(v) = P(w)$, choose $i$ with $v_i \ne 0$; comparing the
$(i, i)$ entries gives $w_i \ne 0$, and comparing the $(i, j)$ entries with the $(i, i)$ entries gives
$v_j w_i = v_i w_j$ for every $j$, so $v = (v_i / w_i) w$ and $[v] = [w]$.

## Description

The real projective plane is [compact](compact.md), [metrizable](metrizable.md),
[path connected](path-connected.md), [locally path connected](locally-path-connected.md) and
[infinite](finite.md). It is the
[quotient of the sphere by the identification of antipodal points](results/sphere-quotient.md).
