---
name: van Mill’s Boolean group
aliases: []
construction: base
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.VanMill.Carrier
  module: TopologyByExample.Spaces.VanMill.Bundle01
forms:
  subject: van Mill’s Boolean group
references:
- {source: van-mill-1983-translations, locator: "§§2–3, Theorem 3.1 and Remark 3.5"}
---
## Definition

Let $E$ be a nontrivial separable completely metrizable topological group
which is path connected and locally path connected, with $x+x=0$ for all $x$.
Such a group is called *Boolean* because of this last condition.

One choice for $E$ consists of the Lebesgue measurable subsets of $(0,1]$,
identifying sets that agree almost everywhere. Addition is symmetric difference
and the distance between two sets is the measure of their symmetric difference.
This is the space of integrable functions with values in the two-element group,
with its $L^1$ metric. Intersecting a set with $(0,t]$ as $t$ increases from
$0$ to $1$ gives a path from the identity to that set, staying in every ball
about the identity containing the set. Translating these paths gives path
connectedness of all balls.

Let $X=E^{\mathbb N}$ with the product topology. This is again a separable,
completely metrizable Boolean group. Products of paths give paths in $X$,
and basic open sets restricting finitely many coordinates to path connected
open sets form a base of path connected neighbourhoods.

Write $G=X\times X$ and $\mathfrak c=|\mathbb R|$. Choose a proper subgroup
$H$ of $G$ with the following two properties and give it the subspace topology.

- Every uncountable closed subset of $G$ meets $H$ in $\mathfrak c$ points.
- For each countable $A\subseteq H$ and continuous $f:H\setminus A\to H$,
  there is a set $S\subseteq H$ of size less than $\mathfrak c$ such that
  for each $x\in H\setminus A$ either $f(x)\in S$ or $f(x)+x\in S$.

The [construction](results/construction.md) chooses points to include in $H$
and points to keep out of it simultaneously.

## Description

There is [exactly one homeomorphism](uniquely-homogeneous.md) carrying any
given point to any other. These maps are all [translations](results/translations.md),
so each squares to the identity, yet there are
[continuum many](results/cardinality.md) of them. Removing just one point
leaves a [rigid space](../punctured-van-mill-group/rigid.md).

The group is [connected and locally connected](locally-connected.md) and
[Baire](baire.md), although [every compact subset is countable](punctiform.md).
