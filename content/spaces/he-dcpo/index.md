---
name: He's locally compact dcpo
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.HeDcpo
  module: TopologyByExample.Spaces.HeDcpo
forms:
  subject: He's locally compact dcpo
references:
  - {source: he-2026-locally-compact-dcpo, locator: "Section 3", note: "A variant with finite alphabets, rational heights and all admissible blocks."}
---
## Definition

This variant of He's construction has a rational height $h(x)$ increasing
weakly up the order and an ordinal rank $r(x)$ decreasing weakly.
The topology is the [Scott topology](../../glossary/scott-topology.md). We first specify markers controlling
the ranks that can occur above a point, then describe the points.

### Ranks and markers

Let $Y_k$ be an alphabet of size $2^{k+1}$ for each $k\in\mathbb N$.
A mask $(M_k)$ with $M_k\subseteq Y_k$ captures a word
$x\in\prod_k Y_k$ if $x_k\in M_k$ for all sufficiently large $k$.
Write $B(c,k)=2^{\lfloor ck\rfloor}$. Call a set of words small if,
for every positive integer $m$, countably many masks of sizes
$|M_k|\le B(1/m,k)$ suffice to capture all its members.

The small sets form a $\sigma$-ideal containing the singletons.
The whole product is not small. Even with $m=1$, a word can escape
each mask in a countable list infinitely often by assigning disjoint
infinite sets of coordinates to the masks.

Let $\kappa$ be the least size of a family of small sets with non-small
union. Index such a family by ordinals below $\kappa$, our **ranks**.
Let $A_a$ be the union through rank $a$. Each $A_a$ is small,
and every countable set of ranks has a strict upper bound below
$\kappa$, since otherwise countably many $A_a$ would cover the union.

Choose $\delta=1/m$ witnessing failure of smallness for the union,
and put $\epsilon=\delta/4$. At each rank $a$ choose masks
$\Gamma(a,j,k)\subseteq Y_k$ indexed by $j\in\mathbb N$,
of size at most $B(\epsilon,k)$, together capturing $A_a$.
These are the markers of rank $a$.

### Bounds on upper sets

Choose real numbers $2\epsilon<p(s)<u(s)<\delta$ for rational $s$,
with $u(t)<p(s)$ whenever $s<t$. This is possible by embedding
a countable linear order in a real interval.
For $i=(q,j,k)\in\mathbb Q\times\mathbb N^2$, put
$$
w_i=\max\{k,\lceil 2/\epsilon\rceil+e(q,j)\},
$$
where $e$ injects $\mathbb Q\times\mathbb N$ into $\mathbb N$.
Thus only finitely many coordinates have weight below any given
bound, and $w_i=k$ eventually for fixed $q,j$.

An array $g$ assigns a subset $g_i\subseteq Y_k$ to every coordinate.
It has exponent $c$ if $|g_i|\le B(c,w_i)$ everywhere.
It covers a set $E$ of points if for all $y\in E$ and all $j,k$,
$$
\Gamma(r(y),j,k)\subseteq g_{h(y),j,k}.
$$
For $c<\delta$ the ranks it can cover are bounded strictly below
$\kappa$. Indeed, for each $q,j$ discard the finitely many entries
where $w_i>k$, replacing them by empty sets. The resulting countable
family of masks has sizes at most $B(\delta,k)$ and captures $A_a$
for each covered rank $a$. Cofinally many such ranks would suffice
to capture the entire union.

### Points

Build codes by recursion on the ranks. At rank $a$ let $P$ be the set
of all earlier codes and let $J=\mathcal P(P)\times\mathbb N$.
A block specifies a rational height for each position in $J$, a
binary relation on $J$, a subset of $P$ for each position, and an array
as a label. Use all such blocks, with one code per position per block.
Prescribe the upper set of a code to consist of its successors in the
block relation and its specified earlier codes. Write $x\le y$ when
$y$ belongs to this prescribed upper set.

A code $x$ is admissible if the following hold.

* $x\le x$. For $x\le y$ we have $h(x)\le h(y)$, the upper set of
  $y$ is contained in that of $x$, and $y\le x$ implies $y=x$.
* An array of exponent $u(h(x))$ covers the upper set of $x$.
* Every nonempty directed subset of the upper set of $x$ consisting
  of rank $r(x)$ codes has a least upper bound $z$ among the codes.
  For each rational $t<h(z)$, some member has height greater than $t$.

Keep precisely the admissible codes whose entire upper sets consist
of admissible codes. By transitivity at these codes their upper sets
remain intact. Since height is monotone on the retained codes, the
height of such a least upper bound is the supremum of the heights
of the directed set. This gives the ordered set of points of the space.

## Description

The space carries its [Scott topology](scott.md) and is a
[$d$-space](d-space.md). It is [locally compact](locally-compact.md)
and [hyperconnected](hyperconnected.md), yet [not sober](sober.md).
It also fails [coherence](coherent.md) and
[first countability](first-countable.md).
