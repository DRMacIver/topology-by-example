---
name: Finitely labelled square
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LabelSquare.Space
  module: TopologyByExample.Spaces.LabelSquare
forms:
  subject: the finitely labelled square
---
## Definition

Write $I=[0,1]$ and choose $f:I\to [I]^{<\omega}$ with every
fibre dense. Such a map exists since each nonempty basic open
interval contains continuum many points. Well-order the pairs of
a nonempty basic open interval and a finite subset of $I$ in
order type $\mathfrak c$. At each step choose a fresh point of
the interval and give it the prescribed value. Assign the empty
set to any remaining points.

Give each point $p=(x,y)$ of $I^2$ the label
$$
L(p)=
\begin{cases}
\{x\}&y=0,\\
f(x)&y>0.
\end{cases}
$$
For each ordinary open $V$ and each finite $F\subseteq I$ take
$$
P(V,F)=\{p\in V:F\subseteq L(p)\}
$$
as a basic open set. At $p$ it suffices to use $F=L(p)$.

## Description

Every finite label occurs densely above the bottom edge in the
ordinary topology. This makes the space [H-closed](h-closed.md).
The finiteness of the labels gives a
[σ-point-finite base](sigma-point-finite-base.md), while the
individual labels on the bottom edge make it a
[closed discrete subspace of size continuum](closed-discrete-continuum.md).
