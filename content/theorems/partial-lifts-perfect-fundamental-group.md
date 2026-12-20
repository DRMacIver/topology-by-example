---
name: Trivial first homology and finitely generated fundamental groups admitting partial lifts
kind: general
concerns:
  properties: [finitely-generated-fundamental-group, trivial-first-homology, finite-fundamental-group]
status: lean
lean: TopologyByExample.LiftedGroups.trivial
---
## Statement

Suppose $X$ has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md)
and [trivial first homology](../properties/trivial-first-homology.md).
If the fundamental group at every basepoint admits
[partial lifts through a free group](order-two-partial-lifts.md),
then each of these groups is trivial.

## Proof

Fix $x\in X$. First homology of the path component of $x$ injects
into that of $X$. Indeed, the singular chains split by path component,
since every singular simplex lies in a single path component together
with all its faces. Thus the component also has trivial first homology.

The degree-one Hurewicz theorem identifies this group with the
abelianisation of $\pi_1(X,x)$. Hence $\pi_1(X,x)$ is perfect. A
[finitely generated perfect group admitting partial lifts](perfect-group-partial-lifts.md)
is trivial. $\blacksquare$
