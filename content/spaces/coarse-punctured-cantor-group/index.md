---
name: Coarse topology on the punctured Cantor group
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TamePieces.W
  module: TopologyByExample.Spaces.TamePieces.CompactSets
forms:
  subject: the coarse topology on the punctured Cantor group
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor group with its product topology. Addition is coordinatewise
modulo $2$, so $x+x=0$ for every $x$. For $n\in\mathbb N$ and $a\in C$ let $[a]_n$ be the set of all
$x\in C$ with $x_k=a_k$ for $k<n$. These *cylinders* are open and closed, and they form a base.

**Few points.** A set $A\subseteq C$ is called *few* if there is a finite set $F\subseteq C$ such that
$A\setminus U$ is finite for every open $U\supseteq F$. Subsets and finite unions of few sets are
few, and a homeomorphism of $C$ maps few sets to few sets. Finite sets are few, and so is the set of terms of
a convergent sequence.

**The sequences.** Let $\mathcal W$ be the set of homeomorphisms $g$ of $C$ with $g(0)=0$ for which
$\{x+g(x):x\in C\}$ is infinite. For each $g\in\mathcal W$ fix a sequence $z^g$ in $C$ with range
$Z_g$ as in the theorem on [the sequences](results/sequences.md). In particular $Z_g$ is not few,
but $g(Z_g)\cap(Z_h+t)$ is few for all $h\in\mathcal W$ and $t\in C$.

**The space.** Let $W=C\setminus\{0\}$. Call $E\subseteq W$ *tame* if it is closed in
$W$ with the topology of a subspace of $C$, and if there are finitely many pairs $(h_i,t_i)\in\mathcal W\times C$
for which $E\setminus\bigcup_i(Z_{h_i}+t_i)$ is few. The closed sets of the space are $W$ and the tame sets.

This is a topology. The empty set is tame, and the union of two tame sets is tame. A subset of a tame set that is
closed in the subspace topology is tame, so intersections of tame sets are tame.

## Description

The topology is coarser than the topology of a subspace of the Cantor set. It is
[T₁](t1.md), [separable](separable.md) and [hyperconnected](hyperconnected.md), so it is [not Hausdorff](../../theorems/hyperconnected-t2-implies-subsingleton.md).
Its homeomorphisms are [the maps that locally are translations](results/homeomorphisms.md), in the sense that
they extend to homeomorphisms of $C$ that fix $0$ and add only finitely many different elements. Therefore
[every homeomorphism has finite order](torsion-homeomorphism-group.md) and
[has a fixed point](homeomorphism-fixed-point-property.md). There are still enough homeomorphisms to make the space
[strongly 2-homogeneous](strongly-2-homogeneous.md) and
[strongly locally homogeneous](strongly-locally-homogeneous.md).
The space is [not compact](compact.md), and the compact-open topology
[does not make its homeomorphism group a topological group](compact-open-homeo-group.md).
