---
name: Rays of compact CW-complexes
parameters: 'a nonempty path connected compact CW-complex $B$ with a chosen vertex $b$'
conditions:
  - id: acyclic
    statement: '$B$ is acyclic'
    lean: '(TopologyByExample.AcyclicSpace (TopologyByExample.AttachedRay.Attachment.carrier A))'
  - id: aspherical
    statement: '$B$ is aspherical'
    lean: '(TopologyByExample.AsphericalSpace (TopologyByExample.AttachedRay.Attachment.carrier A))'
  - id: rational
    statement: '$B$ is rationally acyclic'
    lean: '(TopologyByExample.RationallyAcyclicSpace (TopologyByExample.AttachedRay.Attachment.carrier A))'
  - id: simple
    statement: '$B$ is simply connected'
    lean: '(SimplyConnectedSpace (TopologyByExample.AttachedRay.Attachment.carrier A))'
  - id: first
    statement: '$H_1(B;\mathbb Z)=0$'
    lean: '(TopologyByExample.TrivialFirstHomologySpace (TopologyByExample.AttachedRay.Attachment.carrier A))'
  - id: nonabelian
    statement: '$\pi_1(B,b)$ is nonabelian'
    lean: '¬TopologyByExample.AbelianFundamentalGroupSpace (TopologyByExample.AttachedRay.Attachment.carrier A)'
  - id: group-torsion
    statement: '$\pi_1(B,b)$ contains a nonidentity element of finite order'
    lean: '¬TopologyByExample.TorsionFreeFundamentalGroupSpace (TopologyByExample.AttachedRay.Attachment.carrier A)'
  - id: homology-torsion
    statement: 'some integral homology group of $B$ contains nonzero torsion'
    lean: '¬TopologyByExample.TorsionFreeHomologySpace (TopologyByExample.AttachedRay.Attachment.carrier A)'
lean:
  binders: '(A : TopologyByExample.AttachedRay.Attachment)'
  space: TopologyByExample.AttachedRay.ray A
  module: TopologyByExample.Spaces.AttachedRays
forms:
  subject: a ray of compact CW-complexes
---
## Definition

Let $B$ be a nonempty path connected compact
[CW-complex](../../properties/cw-complex.md). Fix a CW structure and a vertex $b$.
Attach a copy of $B$ to each nonnegative integer on a ray by identifying
its copy of $b$ with that integer. More precisely, take the subspace
$$
R(B)=([0,\infty)\times\{b\})\cup(\mathbb N\times B)
\quad\text{of }\mathbb R\times B,
$$
where $0\in\mathbb N$. Call the first coordinate the *height*.

## Description

Each copy is a retract. To project onto the copy at $n$, keep the second
coordinate at height $n$ and send all other points to $b$. This is continuous
on each [closed cell](values/cw-complex.md), hence on the whole space.
Every loop and every singular cycle has bounded height.

These two observations have different consequences for different attachments.
Noncommuting loops give an [infinitely generated fundamental group](values/finitely-generated-fundamental-group.md)
even when [all reduced homology vanishes](values/acyclic.md).
A simply connected attachment with torsion in homology gives a
[simply connected](values/simply-connected.md) space whose
[homology is not finitely generated](values/finitely-generated-homology.md).
Both failures of finite generation occur on the
[mixed ray](../../spaces/mixed-complex-ray/index.md).
