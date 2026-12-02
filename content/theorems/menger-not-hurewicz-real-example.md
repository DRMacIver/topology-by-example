---
name: A Menger non-Hurewicz real set of size d
kind: general
status: lean
lean: TopologyByExample.ScaleSets.exists_real_menger_not_hurewicz_cardinal_d
references:
- source: tsaban-2017-selection
  locator: Theorem 5.3, Lemma 5.4 and Theorem 5.5
- source: tsaban-zdomskyy-2010-scales
  locator: §3
---
## Statement

There is a set $A\subseteq\mathbb R$ of cardinality exactly $\mathfrak d$ satisfying [$S_1(\Gamma,\mathcal O)$](selection-principles.md) which is Menger, is not Hurewicz, and is not sigma compact.

## Proof

We construct a subset of Cantor space and then embed it into the real Cantor set.
Put $Q=[\mathbb N]^{<\omega}$.
There are two cases, since $\mathfrak b\leq\mathfrak d$.

*Case $\mathfrak b=\mathfrak d$.*
In the [bounding-scale recursion](bounding-scales.md), use a dominating family of size $\mathfrak d=\mathfrak b$ as the prescribed functions.
This gives a dominating family $(f_\alpha)_{\alpha<\mathfrak b}$ which is strictly increasing for eventual domination.
For each $\alpha$, choose the set $a_\alpha$ given by the [complementary-escape construction](complementary-enumeration-escape.md) for $f_\alpha$.
Set $B=Q\cup\{a_\alpha:\alpha<\mathfrak b\}$.

The set $B$ is $\mathfrak b$-concentrated on $Q$.
If $U$ is open and contains $Q$, a [compact support bound](compact-support-bounds.md) gives $g$ bounding the increasing enumerations of all infinite sets outside $U$.
Choose $\alpha$ with $g\leq^*f_\alpha$.
For $\beta\geq\alpha$, the enumeration of $a_\beta$ cannot be bounded by $g$, since that would put it eventually below $f_\beta$.
Thus only fewer than $\mathfrak b$ many $a_\beta$ lie outside $U$.
The [concentration theorem](concentrated-gamma-selection.md) gives $S_1(\Gamma,\mathcal O)$.

Every member of $B$ has infinite complement.
Sending it to the increasing enumeration of that complement defines a continuous map to $\mathbb N^{\mathbb N}$: each value is determined by a finite prefix of the characteristic function.
This image is unbounded.
Otherwise let $g$ bound it and choose $\alpha$ with $g\leq^*f_\alpha$; the complementary enumeration of $a_\alpha$ would then be eventually below $f_\alpha$, a contradiction.
The [continuous-image criterion](selection-continuous-images.md) shows that $B$ is not Hurewicz.
Its cardinality is at most $\mathfrak b$, and the unbounded continuous image gives the reverse inequality, so $|B|=\mathfrak d$.

*Case $\mathfrak b<\mathfrak d$.*
Take an unbounded $F\subseteq\mathbb N^{\mathbb N}$ of size $\mathfrak b$ and a [$\mathfrak d$-scale](dominating-scales.md) $(f_\alpha)$.
Put $C=Q\cup\{\operatorname{range}(f_\alpha):\alpha<\mathfrak d\}$.
Its points are distinct by the defining non-domination condition, so $|C|=\mathfrak d$.
It is $\mathfrak d$-concentrated on $Q$.
Indeed, for $U\supseteq Q$ and a compact support bound $g$ outside $U$, choose $\alpha$ with $g\leq^*f_\alpha$.
A scale point outside $U$ with index $\beta>\alpha$ would satisfy $f_\beta\leq g\leq^*f_\alpha$, a contradiction.

Embed $F$ into Cantor space using the [Baire-space code](selection-critical-cardinals.md).
Prepend the digit $0$ to these points, and prepend $1$ to every point of $C$.
Their union $B$ is homeomorphic to the disjoint sum $F\sqcup C$, since the first-coordinate pieces are clopen.
It has cardinality $\mathfrak b+\mathfrak d=\mathfrak d$.
The copy of $C$ is $\mathfrak d$-concentrated on the tagged copy of $Q$; adjoining fewer than $\mathfrak d$ points preserves this concentration, since the union of two sets of cardinality less than an infinite cardinal still has smaller cardinality.
Thus $B$ satisfies $S_1(\Gamma,\mathcal O)$.
On the copy of $F$ use its original inclusion into $\mathbb N^{\mathbb N}$, and on the copy of $C$ use the constant zero function.
This map is continuous and has unbounded image, so $B$ is not Hurewicz.

In both cases $S_1(\Gamma,\mathcal O)$ [implies Menger](basic-selection-implications.md), since Cantor subspaces are Lindelöf.
The real Cantor embedding preserves the selections and the unbounded continuous image.
The resulting real set is not sigma compact, because [sigma compact spaces are Hurewicz](sigma-compact-hurewicz.md). $\blacksquare$
