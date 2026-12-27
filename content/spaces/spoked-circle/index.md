---
name: Spoked circle
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SpokedCircle.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SpokedCircle.nontrivial_space}
lean:
  type: TopologyByExample.SpokedCircle.Space
  module: TopologyByExample.Spaces.SpokedCircle
forms:
  subject: the spoked circle
---
## Definition

Write $I=[0,1]$, $J=[1/4,3/4]$ and $A=\mathbb R/\mathbb Z$ with its
quotient topology. The residue $[s]\in A$ corresponds to $e^{2\pi i s}$
on the [circle](../circle/index.md). This correspondence is a
homeomorphism, since it is a continuous bijection from the compact
image of $I$ onto a Hausdorff space.

For $r\in J$ let $E_r\colon I\to\mathbb R$ be linear on each third of
$I$, with values $0,r,r-1,0$ at the four successive subdivision points.
Put

$$
D=\{(r,c)\in J\times\{0,1\}^{\mathbb Q} :
      \forall q\in\mathbb Q,\ c_q=1\ \Longrightarrow\ r=q\}.
$$

The **spoked circle** is the subspace $X$ of $A\times I^{\mathbb Q}$
given by the image of

$$
\Phi\colon D\times I\longrightarrow A\times I^{\mathbb Q},\qquad
\Phi((r,c),t)=\bigl([E_r(t)],(c_qt)_{q\in\mathbb Q}\bigr).
$$

All the paths $\Phi(d,\cdot)$ start at the *root* $o=([0],0)$.
When $c=0$ the path covers the *core* $A\times\{0\}$, since its
angle traverses a full turn during the middle third. For each
$q\in J\cap\mathbb Q$ there is one index with $c_q=1$. Write
$\alpha_q$ for its path. It is an arc, with inverse parameter given
by the $q$-coordinate $m_q$ in the second factor. This coordinate
vanishes everywhere off the arc, so the arc meets the core and every
other marked arc exactly at $o$. Its *tip* is $\alpha_q(1)$. Write
$j(z)=(z,0)$ for the core inclusion and $\pi$ for projection onto $A$.

## Description

The spoked circle is [compact](compact.md),
[metrizable](metrizable.md) and [path connected](path-connected.md).
It is a [continuous image of the Cantor fan](results/cantor-fan.md),
yet [no continuous surjection onto itself is null-homotopic](results/surjections.md).

The core inclusion is a [weak homotopy equivalence](results/homotopy-groups.md)
and [induces isomorphisms on singular homology](results/homology-maps.md).
The [fundamental group is infinite cyclic](results/fundamental-group.md)
and [all higher homotopy groups vanish](aspherical.md).
Nevertheless, [no locally connected space dominates $X$ up to homotopy](results/domination.md).
Even the inclusion of the [tips together with their root](results/tips.md)
cannot be deformed into the core. This distinguishes
[semilocal simple connectedness](semilocally-simply-connected.md)
from [semilocal contractibility](semilocally-contractible.md) on $X$.
