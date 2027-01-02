---
name: Partial lifts imply torsion-free fundamental groups
kind: implication
hypotheses: [partial-lifts]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.torsionFree_fundamental
---
## Statement

A space admitting [partial lifts of its fundamental groups](../properties/partial-lifts.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

If $g^n=1$ in $\pi_1(X,x)$ with $n>0$, take a partial lift on
$\{1,g,\ldots,g^n\}$. The identity $1\cdot 1=1$ gives $\ell(1)=1$,
and successive multiplication by $g$ gives $\ell(g)^n=\ell(g^n)=1$.
A free group is torsion-free, so $\ell(g)=1$. Projection gives $g=1$.
$\blacksquare$
