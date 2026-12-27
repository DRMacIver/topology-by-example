---
name: Menger curve
aliases: [Menger sponge, Menger universal curve]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.MengerCurve
  module: TopologyByExample.Spaces.MengerRecognition
forms:
  subject: the Menger curve
---
## Definition

Subdivide the closed unit cube $Q=[0,1]^3$ into $27$ equal closed cubes.
Keep the $20$ cubes that meet an edge of $Q$. Repeat the same construction
inside each retained cube. The **Menger curve** $M$ consists of the points
that survive every stage, with the subspace topology from $\mathbb R^3$.

More precisely, let $D$ consist of the triples in $\{0,1,2\}^3$ with at most
one entry equal to $1$. For $d\in D$ put $f_d(x)=(d+x)/3$. Then
$$
M_0=Q,\qquad M_{n+1}=\bigcup_{d\in D} f_d(M_n),\qquad
M=\bigcap_{n\ge 0}M_n.
$$

## Description

The Menger curve is [compact](compact.md), [connected](connected.md),
[locally connected](locally-connected.md) and [metrizable](metrizable.md).
It has [covering dimension at most one](dim-at-most-one.md).
Every nonempty open set [contains a circle](results/circles.md) and
[admits no continuous injection into the plane](results/nonplanar.md).
Deleting any countable set leaves [the curve](results/countable-deletion.md)
and [each connected open subset](results/open-countable-deletion.md) connected.

The bottom face alone contains enough disjoint segments to rule out a
[countable dispersion set](has-countable-dispersion-set.md). Central
inversion is a [homeomorphism without a fixed point](homeomorphism-fixed-point-property.md).
The boundaries of opposite faces give disjoint circles, forcing a
[nonabelian fundamental group](abelian-fundamental-group.md). This excludes both a
[topological group structure](../../theorems/admits-topological-group-structure-implies-abelian-fundamental-group.md)
and [simple connectedness](../../theorems/simply-connected-implies-abelian-fundamental-group.md),
hence also [contractibility](../../theorems/contractible-implies-simply-connected.md).
Each neighbourhood supports [a continuum of loops](results/small-loops.md)
distinguished in the abelianised fundamental group of the whole curve.
The homeomorphism group is [totally separated](results/homeomorphisms.md).
