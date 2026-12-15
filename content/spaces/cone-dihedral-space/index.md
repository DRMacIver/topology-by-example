---
name: Cone-dihedral space
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ConeDihedral.Pt
  module: TopologyByExample.Spaces.ConeDihedral.Properties
forms:
  subject: the cone-dihedral space
---
## Definition

Let $D_\infty$ be the infinite dihedral group, with rotations $r_i$ and reflections $s_i$ for $i \in
\mathbb{Z}$, and let $X = \mathbb{Z} \times D_\infty$, a countable group. The **cone topology** on
$\mathbb{Z}$ has the sets $j + 2^m\mathbb{N}$ as a base. Define a decreasing sequence of subsets
$A_k$ of $X$ as follows. Put the five elements $(0, r_1)$, $(0, r_{-1})$, $(0, s_0)$, $(1, r_0)$
and $(-1, r_0)$ in blocks $B_0, \dots, B_4$ respectively, and add to each block $B_j$ the infinitely
many elements $(0, r_{4^{p+1}})$ for $p = \langle j, i \rangle$ ($i \in \mathbb{N}$, using a fixed
pairing of $\mathbb{N}^2$ onto $\mathbb{N}$). Let $A_k$ consist of the identity together with all
blocks $B_j$ with $j \ge k$.

The topology on $X$ has as a subbase of closed sets the sets $L \times \{h\}$ and
$\{(l + a_z, h\,a_d) : l \in L,\ a = (a_z, a_d) \in A_k\}$, where $L$ ranges over compact subsets of the cone
topology on $\mathbb{Z}$, $h$ over $D_\infty$ and $k$ over $\mathbb{N}$. The second kind of set is the image of $A_k$ under left translation by elements of $L \times \{h\}$, and left translations of the group permute the subbasic closed sets, so they are homeomorphisms.

## Description

The space is [compact](compact.md) and [T₁](t1.md) but not [Hausdorff](t2.md).
It is [uniquely homogeneous](uniquely-homogeneous.md): every homeomorphism is a left translation. So
its homeomorphism group is isomorphic to $\mathbb{Z} \times D_\infty$, which is
[countable](countable-homeomorphism-group.md), [not abelian](abelian-homeomorphism-group.md) and
[not torsion](torsion-homeomorphism-group.md). The space is
[not countable dense homogeneous](countable-dense-homogeneous.md), and the compact-open topology on
its homeomorphism group is [not a group topology](compact-open-homeo-group.md).
