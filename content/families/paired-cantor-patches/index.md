---
name: Paired Cantor patches
parameters: 'a coherent pair of patches at each binary sequence and a closed set $K$ of cardinality $\mathfrak c$'
conditions:
  - id: rich
    statement: 'the patches fulfil every eligible request for paired limits'
    lean: 'D.system.Rich'
  - id: exact
    statement: 'the ambient space admits exact selections'
    lean: 'D.system.ExactSelection'
  - id: split
    statement: 'the binary coordinate is continuous in the ambient space'
    lean: 'D.system.Split'
  - id: slice
    statement: 'exact selections exist on each of the two slices'
    lean: 'D.system.SliceSelection'
  - id: sampled
    statement: 'the carrier is the closure of a countable sample'
    lean: 'D.Sampled'
  - id: large-sample
    statement: 'a separable subspace of the carrier contains a discrete set of size $\mathfrak c$'
    lean: 'D.LargeSample'
  - id: many-isolated
    statement: 'the carrier has $\mathfrak c$ isolated points'
    lean: 'D.ManyIsolated'
lean:
  binders: '(D : TopologyByExample.TwinPatches.Carrier)'
  space: TopologyByExample.TwinPatches.Carrier.Space D
  module: TopologyByExample.Spaces.TwinPatchExamples
forms:
  subject: a space of paired Cantor patches
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 2.3(1) and Question 2.4(2), author copy p. 5'
    note: 'The theorem reports a locally compact example of Buzyakova. The question adds countable paracompactness. The construction here is independent of that example.'
---
## Definition

Let $C=2^{\mathbb N}$ be the Cantor space and $X=C\times\{0,1\}$ as a set.
Write $p(a,b)=a$ for the **code** of a point and call the two points
with code $a$ **twins**. Write $[a|n]$ for the cylinder of all codes
agreeing with $a$ in the first $n$ positions.

At each $x\in X$ choose a countable **patch** $P_x\ni x$ on which $p$
is injective, with $p[P_x]$ compact. The patches of twins must be disjoint.
Require coherence. If $y\in P_x$, then for some $n$
$$
P_x\cap p^{-1}[p(y)|n]=P_y\cap p^{-1}[p(y)|n].
$$
Give $x$ the neighbourhood base of all cuts
$P_x\cap p^{-1}[p(x)|n]$. The space of the family is a closed
subspace $K$ of $X$ of cardinality $\mathfrak c$, called the **carrier**.

A **request** lists points $x_{ni}$ and labels $c_{ni}\in C$ for
$n,i\in\mathbb N$. Its target is
$$
B=\bigcap_n\overline{\{p(x_{ni}):i\in\mathbb N\}}.
$$
It is eligible if $B$ is uncountable. The system is **rich** if every
eligible request has paired limits. This means that there are $a,t\in C$
and, for each $b=0,1$, choices $k_j\ge j$ and $i_j$ such that
$$
p(x_{k_j i_j})\ne a,\qquad x_{k_j i_j}\longrightarrow(a,b),\qquad
c_{k_j i_j}\longrightarrow t .
$$
The choices may depend on $b$ but $a$ and $t$ are common.

The **exact selection** condition concerns arbitrary subsets $A_n\subseteq X$.
Whenever $\bigcap_n\overline{p[A_n]}$ is uncountable, there must be
$x_n\in A_n$ converging to a point $x$ of $X$ with $p(x_n)\ne p(x)$
for every $n$. Exact selections on a **slice** mean the same condition
with every $A_n$ contained in $C\times\{b\}$ for that fixed $b$.
The system is **split** if the second coordinate is continuous.

## Description

Each [patch is homeomorphic to its projection](results/sheets.md).
This gives a [locally compact](values/locally-compact.md),
[locally countable](values/locally-countable.md) space with
[a $G_\delta$ diagonal](values/gdelta-diagonal.md).
Every carrier is [hereditarily realcompact](values/hereditarily-realcompact.md).

The [paired construction](results/schedule.md) gives
[countable extent](values/rich-extent.md) and
[countable paracompactness](values/rich-paracompact.md).
It admits [exact selections](results/doubling.md), hence also
[clopen separation](values/exact-ultranormal.md). Yet
[no coarser metrizable topology exists](values/not-submetrizable.md),
even for the [separable example](../../spaces/paired-cantor-sample/index.md).
The obstruction is that every continuous map into a second countable
Hausdorff space [identifies two twins](results/coincidence.md).

[Changing just the binary labels of the children](results/recolour.md)
leaves the selected codes intact and makes the two slices clopen.
These spaces admit a [separable metrizable compression](values/split-compression.md).
Both constructions have [separable closed carriers of full size](results/markers.md).
