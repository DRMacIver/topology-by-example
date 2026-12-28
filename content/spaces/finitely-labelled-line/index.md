---
name: Finitely labelled line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LabelLine.Space
  module: TopologyByExample.Spaces.FinitelyLabelledLine
forms:
  subject: the finitely labelled line
---
## Definition

Choose $f:\mathbb R\to [\mathbb R]^{<\omega}$ with every fibre
dense in the usual topology. For instance, well-order all pairs
$(I,F)$ of a nonempty bounded open interval with rational endpoints
and a finite set of reals in order type $\mathfrak c$. For each
pair choose a fresh $x\in I$ and set $f(x)=F$. This is possible
since fewer than $\mathfrak c$ points have been used at each
stage. Assign the empty set to any remaining points.

Give each $x\in\mathbb R$ the finite label $L(x)=\{x\}\cup f(x)$.
The basic open sets are
$$
P(V,F)=\{x\in V:F\subseteq L(x)\}
$$
for $V$ Euclidean open and $F$ finite. A neighbourhood base at
$x$ consists of the sets $P(V,L(x))$ with $x\in V$.

## Description

The labels give a [σ-point-finite base](sigma-point-finite-base.md)
and [prevent separability](separable.md). The distance from each
point to the rest of its label gives a
[cover by countably many closed discrete subspaces](sigma-closed-discrete.md).
The space remains connected, and
[every point is a cut point](cut-point-space.md).
