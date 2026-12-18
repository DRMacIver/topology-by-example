---
name: 'A countably generated free quotient of infinite rank obstructs finitely generated homology'
kind: general
concerns:
  properties: [path-connected, finitely-generated-homology, finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.not_fgHomology_of_freeQuotient
---
## Statement

Let $X$ be path connected. If $\pi_1(X,x)$ maps onto the free group
on countably infinitely many letters, then $X$ does not have
[finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

Compose the epimorphism with abelianisation to obtain a surjection
onto the direct sum of countably infinitely many copies of $\mathbb Z$.
It factors through the abelianisation of $\pi_1(X,x)$, which is
$H_1(X;\mathbb Z)$ by the Hurewicz theorem in degree one.
The direct sum cannot be finitely generated, since any finite
collection of elements has support in a common finite set.
Consequently $H_1(X;\mathbb Z)$ is not finitely generated. $\blacksquare$
