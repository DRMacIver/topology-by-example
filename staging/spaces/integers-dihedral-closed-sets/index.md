---
name: Integers with dihedral closed sets
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DihedralIntegers"
  module: TopologyByExample.Spaces.DihedralSpace.Space
forms:
  subject: the space of integers with dihedral closed sets
---
## Definition

Let $G$ be the group of the maps $x\mapsto x+k$ and $x\mapsto-x+k$ with $k\in\mathbb Z$. It acts on $\mathbb Z$ and, by the same
formulas, on the compact metrizable ring $\mathbb Z_2$ of $2$-adic integers, in which $\mathbb Z$ is dense. Call
$m\in\mathbb Z_2$ *generic* if $2m\notin\mathbb Z$, and let $\Gamma$ be the set of generic points. It is invariant under $G$. A
generic point does not belong to $\mathbb Z$.

Fix a function $\varphi:\mathbb Z_2\to\mathbb Z$ with the following properties.

1. $\varphi(g(m))=g(\varphi(m))$ for all $m\in\Gamma$ and $g\in G$.
2. Every nonempty open subset of $\mathbb Z_2$ contains some $m\in\Gamma$ with $\varphi(m)=0$.
3. For every permutation $h$ of $\mathbb Z$ that does not belong to $G$ there are $m\in\Gamma$, $e\in\mathbb Z_2$ and a sequence of
   distinct integers $n_k$ such that $n_k\to m$ and $h(n_k)\to e$ in $\mathbb Z_2$, and $h(\varphi(m))\ne\varphi(e)$ if
   $e\in\Gamma$.

[Such a function exists](results/code.md). For $Y\subseteq\mathbb Z$ let $L(Y)\subseteq\mathbb Z_2$ be the set of all points $m$ such that every
neighbourhood of $m$ contains infinitely many points of $Y$. Let $X$ be the set $\mathbb Z$ in which a set $Y$ is closed if
$Y=\mathbb Z$ or
$$
L(Y)\text{ is finite},\quad L(Y)\subseteq\Gamma\quad\text{and}\quad\varphi(L(Y))\subseteq Y.
$$

*This is a topology.* We have $L(\varnothing)=\varnothing$ and $L(Y\cup Z)=L(Y)\cup L(Z)$, so the union of two closed sets is closed.
If $Y$ is the intersection of a nonempty family of closed sets $Y_i\ne\mathbb Z$, then $L(Y)\subseteq L(Y_i)$ for all $i$. So
$L(Y)$ is a finite subset of $\Gamma$, and $\varphi(L(Y))$ is contained in every $Y_i$ and hence in $Y$. Thus intersections of closed sets are closed.

Finite sets are closed, as $L(Y)=\varnothing$ for finite $Y$. More generally, let $D$ be the set of terms of a sequence of distinct
integers that converges to $m\in\Gamma$. Then $L(E)\subseteq\{m\}$ for all $E\subseteq D$, and so $E\cup\{\varphi(m)\}$ is closed.

*The maps in $G$ are homeomorphisms.* Let $g\in G$ and let $Y\neq\mathbb Z$ be closed. Then $L(g^{-1}(Y))=g^{-1}(L(Y))$ is a finite
subset of $\Gamma$. If $m$ belongs to it, then $g(\varphi(m))=\varphi(g(m))\in Y$. So $g^{-1}(Y)$ is closed.

## Description

The space is T₁, [compact](compact.md) and [hyperconnected](hyperconnected.md). The function $\varphi$ is chosen so that
[the maps in $G$ are the only homeomorphisms](results/homeomorphisms.md). Hence there are
[countably many homeomorphisms](countable-homeomorphism-group.md), among them
[translations of infinite order](torsion-homeomorphism-group.md). Any two points
[are exchanged by a homeomorphism](bihomogeneous.md), but the space is
[not strongly 2-homogeneous](strongly-2-homogeneous.md).

For compact Hausdorff spaces the compact-open topology makes the homeomorphism group
[a topological group](../../theorems/compact-t2-implies-compact-open-homeo-group.md). Here
[this fails](compact-open-homeo-group.md): every neighbourhood of any homeomorphism contains the translations $x\mapsto x+n$ for all
$n$ outside a set that is nowhere dense in $\mathbb Z_2$.
