---
name: 'Vanishing first homology in submaximal spaces'
kind: implication
hypotheses: [submaximal, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.SubmaximalSpace.finite_pi1
---
## Statement

A [submaximal](../properties/submaximal.md) space with
[trivial first homology](../properties/trivial-first-homology.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

For each path component $C$, the inclusion of the singular chain
complex of $C$ splits by projecting onto the simplices in $C$.
Thus $H_1(C;\mathbb Z)=0$. By the degree-one Hurewicz theorem
each fundamental group of $C$ has trivial abelianisation.
Since it is [free](submaximal-free-fundamental-groups.md),
its abelianisation is free abelian on the same basis. The basis
is empty, so the group itself is trivial. $\blacksquare$
