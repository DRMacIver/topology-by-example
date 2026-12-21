---
name: Dyadic mapping telescope of the five-sphere
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.DyadicTelescope.nontrivial, lean_proof: "by have := TopologyByExample.DyadicTelescope.nontrivial; exact inferInstance"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.DyadicTelescope.nontrivial}
lean:
  type: TopologyByExample.DyadicTelescope.Space
  module: TopologyByExample.Spaces.DyadicTelescope.Euler
forms:
  subject: the dyadic mapping telescope
---
## Definition

Fix the south pole $w$ of the unit sphere $S^5\subseteq\mathbb R^6$.
Let $f(x)=w-2\langle x,w\rangle x$ be the reflection of $w$ in the
hyperplane perpendicular to $x$.

For each integer $n\ge 0$ take a cylinder $S^5\times[0,1]$.
The telescope $T$ is the union of their images in $\mathbb R^{13}$ under
$$
q_n(x,s)=\bigl(n+s,\ (1-s)x+sf(x),\ s(1-s)x\bigr).
$$
Use the subspace topology. The first coordinate is the *height*.

The last six coordinates recover $x$ at nonintegral heights. At a seam
we have $q_n(x,1)=q_{n+1}(f(x),0)$. Thus the outgoing end of each
cylinder is attached to the next sphere by $f$. The map from the sum of
the cylinders is proper since the inverse image of a compact set is
closed in a finite union of compact cylinders. In particular it is a
closed quotient map.

## Description

The telescope is [simply connected](simply-connected.md) and has
[vanishing Euler characteristic](euler-characteristic-zero.md).
Its integral homology is [torsion-free](torsion-free-homology.md),
but [fails to be finitely generated](finitely-generated-homology.md)
already in degree five.
