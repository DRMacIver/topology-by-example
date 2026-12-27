---
name: 'Finite generation for free fundamental groups'
kind: general
concerns:
  properties: [finitely-generated-homology, finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.fg_pi1_of_free_of_fg_homology
---
## Statement

Suppose every fundamental group of $X$ is free.
If $H_1(X;\mathbb Z)$ is finitely generated, then $X$ has
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md).

## Proof

Fix $x\in X$ and let $C$ be its path component.
The singular chain complex of $X$ splits as a direct sum over
the path components, since a singular simplex lies in a single
path component and all its faces lie there as well.
Thus $H_1(C;\mathbb Z)$ is a direct summand of $H_1(X;\mathbb Z)$,
hence is finitely generated.

The degree-one Hurewicz theorem identifies $H_1(C;\mathbb Z)$ with
the abelianisation of $\pi_1(C,x)=\pi_1(X,x)$. The abelianisation
of a free group is free abelian on the same basis. That basis must
therefore be finite. $\blacksquare$
