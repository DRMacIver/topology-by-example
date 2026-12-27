---
name: Testing a homotopically fixed set by end maps
kind: general
concerns:
  properties: [contractible, path-connected]
status: lean
lean: TopologyByExample.Dendroids.invariant_iff
---
## Statement

Let $A$ be a subset of a space $X$. The following are equivalent.

* $H(A\times I)=A$ for every continuous $H:X\times I\to X$ with
  $H(x,0)=x$.
* $f(A)\subseteq A$ for every continuous self-map $f$ homotopic
  to the identity.

Here $I=[0,1]$. Such a set is called **homotopically fixed**.

## Proof

*From the first condition*, use $f$ as the last slice of a deformation.

*From the second*, each slice $H(-,t)$ maps $A$ into $A$ since the
deformation up to time $t$ joins it to the identity. The initial
slice covers $A$. $\blacksquare$
