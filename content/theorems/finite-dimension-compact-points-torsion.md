---
name: 'Torsion-free fundamental groups from local path homotopies and compact point closures'
kind: general
concerns: {properties: [finite-dimensional, meta-lindelof, aspherical, compact, torsion-free-fundamental-group]}
status: lean
lean: TopologyByExample.Escape.of_compact_points
---
## Statement

Suppose $X$ is [finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[meta-Lindelöf](../properties/meta-lindelof.md), and each point has
compact closure. If every point has an open neighbourhood in which
any two paths with the same endpoints are homotopic in $X$ relative
to those endpoints, then $X$ has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Let $d$ bound the dimension. In the
[periodic chain argument for path homotopies](finite-dimension-compact-images-torsion.md)
the covering hypotheses supply a uniform multiplicity bound for
refinements over images of compact second countable spaces. These
images arise from the finitely many simplices in the comparison for
a putative nonidentity element of finite order. Here the
[refinement with compact point closures](finite-dimension-compact-points-refinement.md)
supplies the same bound $(d+1)(d+2)$. The comparison therefore forces
the order of the element to divide one. $\blacksquare$
