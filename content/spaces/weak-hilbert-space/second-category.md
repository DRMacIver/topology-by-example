---
value: false
status: lean
lean: TopologyByExample.WeakHilbert.isMeagre_univ
lean_proof: "fun h ↦ h TopologyByExample.WeakHilbert.isMeagre_univ"
---
Every nonempty weakly open set contains a translate of the common
kernel of finitely many continuous linear functionals. For $m$ functionals,
this kernel meets the span of the first $m + 1$ standard basis vectors in a
nonzero vector. The open set therefore contains an affine line and is norm
unbounded.

Hence each closed norm ball $\{x \in H : \lVert x \rVert \le r\}$ has empty
weak interior. Since each ball is [weakly compact](results/compact-balls.md)
and $H$ is Hausdorff (being [submetrizable](submetrizable.md)), each ball is
weakly closed and therefore nowhere dense. The balls of positive integer
radius cover $H$, so $H$ is meagre and not of second category. $\blacksquare$
