---
name: Finite generation of the first homology group from the fundamental group
kind: general
concerns:
  properties: [path-connected, finitely-generated-fundamental-group, finitely-generated-homology]
status: lean
lean: TopologyByExample.moduleFinite_firstHomology_of_fg_pi1
---
## Statement

Let $X$ be [path connected](../properties/path-connected.md) and $x\in X$.
If $\pi_1(X,x)$ is [finitely generated](../properties/finitely-generated-fundamental-group.md),
then so is $H_1(X;\mathbb Z)$.

## Proof

The degree-one Hurewicz theorem identifies $H_1(X;\mathbb Z)$ with
the abelianisation of $\pi_1(X,x)$. The images of any finite generating set
for the fundamental group generate this quotient. $\blacksquare$
