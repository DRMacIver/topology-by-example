---
name: Two uniquely homogeneous graphs joined at a point
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.SharpGraphs.JoinedGraph.not_homogeneous, lean_proof: "not_subsingleton_iff_nontrivial.1 fun _ ↦ TopologyByExample.SharpGraphs.JoinedGraph.not_homogeneous ⟨fun x y ↦ ⟨Homeomorph.refl _, Subsingleton.elim x y⟩⟩"}
lean:
  type: TopologyByExample.SharpGraphs.JoinedGraph
  module: TopologyByExample.Spaces.SharpGraphs.JoinedGraph
forms:
  subject: two uniquely homogeneous graphs joined at a point
---
## Definition

For $q\in\{2,3\}$ let $A_q$ be the [quadratic transversal graph](../../families/quadratic-transversal-graphs/index.md) over the field with $q$ elements, where $D$ has one element, $L=\mathbb N$ and $J$ is empty. For a point $x\in A_q$ with
$m(x)=(a,f,g)$ let $p(x)=(f_{0,l})_{l\in\mathbb N}$ be the row of $f$ with index $0$. It is a family of functions in $W$ with finitely many nonzero entries, and $\|p(x)\|$ is the largest norm of an entry. Choose a dense sequence $(c_n)_{n\in\mathbb N}$ in the
[separable](../../families/quadratic-transversal-graphs/values/separable.md) space $A_q$ and put
$$
\varphi(x)=\sum_{n\in\mathbb N}2^{-n}\max\big(0,\,1-\|p(x)-p(c_n)\|\big)\qquad(x\in A_q).
$$
This is a [positive continuous function](results/height.md) on $A_q$ with infimum $0$. The value $\varphi(x)$ depends only on $p(x)$.

Let $A$ be the disjoint sum of $A_2$ and $A_3$. The space is $X=A\cup\{o\}$ for a new point $o$. The set $A$ is open and has its original topology. The neighbourhoods of $o$ are the sets that contain $\{o\}\cup\{x\in A:\varphi(x)<\varepsilon\}$ for some $\varepsilon>0$.

## Description

The space is [metrizable](metrizable.md) and [connected](connected.md). Removing $o$ separates it into the connected spaces $A_2$ and $A_3$, which [have no cut points](../../theorems/transversal-graph-no-cut-points.md) themselves. So [every homeomorphism fixes $o$](results/homeomorphisms.md), and the homeomorphism group is the product
of the groups of $A_2$ and $A_3$. It is an [uncountable](countable-homeomorphism-group.md) [abelian](abelian-homeomorphism-group.md) group in which the sixth power of every element is the [identity](torsion-homeomorphism-group.md). There are
[three orbits](finitely-many-orbits.md). In the compact-open topology composition is [not continuous](compact-open-homeo-group.md).
