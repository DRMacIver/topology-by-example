---
name: Space of almost constant functions with two ends
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.HiddenValues.Cone TopologyByExample.HiddenTree.Cantor TopologyByExample.BinaryTree"
  module: TopologyByExample.Spaces.HiddenValueSpaces
forms:
  subject: the space of almost constant functions with two ends
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set, and let $I$ be a set with $|I|=\mathfrak c$, for example $I=C$. Let $P$ be the set of finite sequences of $0$s and $1$s, ordered by extension, and let $\bot\in P$ be the empty sequence. Fix a sequence $e_0,e_1,\dots$ in which every element of $P$ occurs, with $e_0=\bot$. For $u\in C$ let
$$h(u)=\sum_{n=0}^\infty\frac{u_{2n}}{2^{n+1}}\in[0,1].$$
Let $\lambda(u)=e_n$, where $n$ is the least index with $u_{2n+3}=1$, and let $\lambda(u)=\bot$ if there is no such index.

An *inner point* is a function $f:I\to C$ that has a constant value $u$ outside a countable subset of $I$ and for which $0<h(u)<1$. We call $u$ the *root value* of $f$, $h(f)=h(u)$ the *height* and $\ell(f)=\lambda(u)$ the *label* of $f$. There are two more points, the *ends* $c_0$ and $c_1$. They have the heights $h(c_0)=0$ and $h(c_1)=1$, and their label is $\bot$. Let $X$ be the set of all inner points and ends. For $i\in I$ and $n\in\mathbb N$ let $g_{i,n}:X\to\mathbb R$ be the function that is $0$ at the ends and has the value
$$g_{i,n}(f)=h(f)\,(1-h(f))\,f(i)_n$$
at an inner point $f$. We give $X$ the coarsest topology for which $h$ and all functions $g_{i,n}$ are continuous.

The **space of almost constant functions with two ends** is the set $X$ with the [layered topology](../../glossary/layered-topology.md) for the labels $\ell$.

## Description

The functions $f\mapsto f(i)_n$ are continuous on the open set of inner points. The sets $\{x\in X:|h(x)-h(c_j)|<\delta\}$ with $\delta>0$ form a neighbourhood base at the end $c_j$ in the topology of $X$, because $0\le g_{i,n}\le h(1-h)$.

*Extension.* Let $J\subseteq I$ and $D\subseteq X$ be countable, and let a function $g:J\to C$, a number $s\in(0,1)$, a label $p\in P$ and a digit $b\in\{0,1\}$ be given. Then there is an inner point $f\notin D$ that agrees with $g$ on $J$ and has the height $s$, the label $p$, and a root value $u$ with $u_1=b$. For the digits $u_{2n}$ give the height, the digits $u_{2n+3}$ give the label, and $u_1$ is free. At one more point $i\in I\setminus J$ we choose a value $f(i)$ that is different from those of the inner points in $D$. In particular, $\ell$ has [dense layers](../../glossary/layered-topology.md).

*Determination.* An inner point is determined by its values. So $h$ and the functions $g_{i,n}$ separate the points of $X$, and $X$ is a completely regular Hausdorff space.

The space is [connected](connected.md), although [every connected set of inner points has at most one point](results/connected-sets-of-inner-points.md). So the two ends form [a set with totally disconnected complement](has-countable-dispersion-set.md). There is [no single point with this property](has-dispersion-point.md), and the space is even [the union of two disjoint connected sets with more than one point](biconnected.md).

The space is [semiregular](semiregular.md), [functionally Hausdorff](functionally-hausdorff.md) and [sequentially compact](sequentially-compact.md). It is [a union of countably many nowhere dense sets](second-category.md). So it is not compact, since compact Hausdorff spaces [are Baire spaces](../../theorems/regular-weakly-locally-compact-implies-baire.md) and nonempty Baire spaces [are of the second category](../../theorems/baire-nonempty-implies-second-category.md). It satisfies the [countable chain condition](countable-chain-condition.md), but it is [not separable](separable.md).
