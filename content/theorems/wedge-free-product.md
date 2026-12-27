---
name: The fundamental group of a wedge with contracting neighbourhoods
kind: general
concerns:
  operators: [wedge]
  properties: [path-connected, t1, abelian-fundamental-group, finite-fundamental-group, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.WedgeAt.fundamentalGroup
---
## Statement

Let $X,Y$ be path connected [T₁ spaces](../properties/t1.md).
Identify $x\in X$ and $y\in Y$ to form the wedge $X\vee Y$.
Suppose $x,y$ have open neighbourhoods $A,B$ respectively
contracting to those points while keeping them fixed. For every
$w\in X\vee Y$,
$$
\pi_1(X\vee Y,w)\cong\pi_1(X,x)\ast\pi_1(Y,y).
$$

## Proof

Use the open cover $X\vee B$, $A\vee Y$ as in the
[homology calculation](wedge-positive-homology-sum.md).
Extending each contraction by the identity on the opposite
summand gives deformation retractions onto $X,Y$. The two open
sets are therefore path connected. Their intersection $A\vee B$
contracts to the joining point by pasting the contractions, which
agree at that point. The pieces on which these maps are pasted
are closed since the joining points are closed.

At the joining point, [Seifert–van Kampen](seifert-van-kampen.md)
now gives a free product, since the group of the overlap is trivial.
The two deformation retractions identify the factors. A path to
$w$ transports the resulting isomorphism there. $\blacksquare$
