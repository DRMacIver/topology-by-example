---
name: Compact antichains with many limits below a bounded sequence
kind: general
concerns:
  properties: [first-countable, compact, locally-compact, scott, d-space]
status: lean
lean: TopologyByExample.ScottSequences.Bounded.bounded_sequence
---
## Statement

In a space with [specialisation order](../glossary/specialisation-preorder.md)
$\le$, say that a set $M$ has *countable order tests* if there are
countably many open sets such that whenever $a,b\in M$ and $a\not\le b$,
one of the sets contains $a$ and misses $b$.

There is a [Scott](../properties/scott.md) [$d$-space](../properties/d-space.md)
that is [first-countable](../properties/first-countable.md),
[compact](../properties/compact.md) and [locally compact](../properties/locally-compact.md).
It has a greatest point $\top$ and a sequence $(p_i)$ with the
following properties.

* The $p_i$ are pairwise incomparable and converge to every point.
  Each point except $\top$ dominates only finitely many terms.
* There is a common lower bound $x$ for which $\downarrow x$ has
  no countable order tests.
* Every finite set of terms has a decreasing sequence of upper
  bounds. No lower bound of that decreasing sequence dominates two
  distinct terms of $(p_i)$.
* There are compact antichains $A_i\subseteq\downarrow p_i$ of
  cardinality $\mathfrak c$, each without countable order tests.
  Each $A_i$ has a countable subset that is not a relative $G_\delta$.
  It contains an injective sequence converging to **every**
  point of $A_i$, with $\mathfrak c$ limits outside its range.
  Every nonempty open set contains **all of $A_i$** for every
  sufficiently large $i$.

The exception for $\top$ is necessary by
[first-countable Scott sobriety](first-countable-locally-compact-scott-d-space-implies-sober.md).
It can be removed on
[dropping any one of the four hypotheses](scott-sequence-hypotheses.md).
Each $A_i$ attains the [largest possible cardinality](compact-antichain-dichotomy.md)
and [contains no Cantor copy](scott-antichains-without-cantor-copies.md).

## Proof

*A space of sets with markers.* Write $I_i=\{j\in\mathbb N:j<i\}$.
Let $R$ consist of pairs $S\subseteq\mathbb N$ and
$T\subseteq\mathbb N\times\mathbb N$ satisfying
$$
I_{n+1}\subseteq S \quad\Longrightarrow\quad
(n,k)\in T\text{ for some }k.
$$
Order the pairs by inclusion in both coordinates. Call the members
of $T$ markers, with $(n,k)$ in row $n$. A basic open set requires
finitely many specified members of $S$ and finitely many specified
markers.

This gives a countable base and the indicated specialisation order.
Directed unions satisfy the displayed condition, since each prefix
is finite. Every basic neighbourhood of a directed union meets the
directed family. Thus $R$ is a $d$-space.

Every basic neighbourhood of a point contains a finite pair below
the point. Take the required members of both sets and supply one
marker from the point for each row required by the resulting finite
first coordinate. Only finitely many rows need a marker. The upper
cone of this finite pair is an open neighbourhood of the original
point inside the given neighbourhood. In particular $R$ is a
[$C$-space](../properties/c-space.md). Its least point makes it compact.

Put
$$
r_i=(\mathbb N\setminus\{i\}, I_i\times\mathbb N),\qquad
r_{i,k}=(\mathbb N\setminus\{i,i+1+k\}, I_i\times\mathbb N).
$$
The $r_i$ are pairwise incomparable. For a finite set of indices take
$n$ at least as large as each index and put
$$
a_j=\bigl(\mathbb N,\ (\mathbb N\times\mathbb N)
                 \setminus(\{n\}\times I_j)\bigr).
$$
These are decreasing upper bounds of the specified $r_i$.
Any point dominating two distinct $r_i$ has first coordinate
$\mathbb N$ and hence has a marker in row $n$. No marker in
this row survives in every $a_j$. This proves the assertion
about lower bounds.

For fixed $i$, the $r_{i,k}$ form an antichain below $r_i$.
As $k$ tends to infinity they converge to $r_i$, since the second
omission eventually avoids each finite set of requirements.
They therefore converge to each $r_{i,l}$ as well.

*The double arrow.* Let $D$ be the
[double arrow space](../spaces/double-arrow/index.md).
No countable family of opens separates all its points. Indeed, by
[zero-dimensionality](../spaces/double-arrow/totally-separated.md)
and [hereditary Lindelöfness](../spaces/double-arrow/hereditarily-lindelof.md),
each open is a countable union of clopens. A countable separating
family would give a countable separating family of clopens.
Their indicator functions would embed the compact space $D$ into
a countable product of two-point discrete spaces, contrary to
[failure of second countability](../spaces/double-arrow/second-countable.md).

Let $D_+$ and $D_-$ be the same set with the topologies generated
by the open upper and lower rays respectively. Each is a $d$-space
for the corresponding complete chain, with the order reversed for
$D_-$. Indeed, if a supremum lies strictly above a threshold, some
member of the set lies strictly above it. Each is a $C$-space. In
$D_+$, if $y<x$ lies in a given open neighbourhood of $x$, the cone
$\uparrow y$ lies in the neighbourhood and contains $x$ in its
interior. If there is no such $y$, the neighbourhood is $\uparrow x$.
The dual argument works for $D_-$.

Both spaces are first countable. For $D_+$ take the upward
closures of the members of a
[countable local base](../spaces/double-arrow/first-countable.md)
in the order topology at $x$. Each is a neighbourhood in $D_+$,
since each original neighbourhood contains an interval $(a,x]$
with $a<x$ unless $x$ is least, in which case the upward closure
is the whole space. These sets refine every open upper neighbourhood of $x$.
Use downward closures for $D_-$.

*The product.* Put $P=D_+\times D_-$, $Y=P^{\mathbb N}$ and
$X=R\times Y$. Finite products preserve the
[$C$-space](product-c-space.md) and [$d$-space](product-d-space.md)
properties. The least point of $P$ makes $P$ compact and lies in
every nonempty closed set. Thus $Y$ is again a
[$C$-space](countable-power-c-space.md) and a
[$d$-space](countable-power-d-space.md). Hence $X$ is
[locally compact](c-space-implies-locally-compact.md) and has
the [Scott topology](c-space-d-space-implies-scott.md). It is
first countable by the countable product construction, and compact
since it has a least point.

Let $d_i(t)\in Y$ have value $(t,t)$ in coordinate $i$ and the
greatest point of $P$ elsewhere. The map $d_i:D\to Y$ is continuous
and its image is an antichain, since comparing two images compares
the parameters in both orders. Now take
$$
x=(\bot_R,\top_Y),\qquad p_i=(r_i,\top_Y).
$$
The decreasing bounds above work with second coordinate $\top_Y$.

*The antichains.* Place a copy of $D$ above $r_{i,0}$ and a single
point above each $r_{i,k+1}$. Put
$$
A_i =
  \{(r_{i,0},d_i(t)):t\in D\}
  \ \cup\ \{(r_{i,k+1},\top_Y):k\in\mathbb N\}.
$$
This is an antichain below $p_i$. Different indices are incomparable
in the first coordinate and distinct points at index zero are
incomparable in the second. The sequence in the second set converges
to every point of $A_i$. Indeed, its first coordinate converges to
every $r_{i,l}$ and its second is always greatest.
Its range is compact, since an open set containing its first point
covers a tail. The first set is a continuous image of $D$, hence
also compact. It lies outside the range of the sequence and has
[cardinality $\mathfrak c$](../spaces/double-arrow/cardinality-c.md),
so $|A_i|=\mathfrak c$ as well.

The continuous injection $t\mapsto(r_{i,0},d_i(t))$ takes $D$ into
$A_i$. Likewise $t\mapsto(\bot_R,d_0(t))$ maps $D$ continuously
and injectively onto an antichain in $\downarrow x$. In either
case countable order tests would pull back to a countable family
separating the points of $D$.

Let $S$ be the preimage of a countable dense set $Q$ under the
[projection](../spaces/double-arrow/results/projection.md)
$D\to[0,1]$. Its fibres are finite, so $S$ is countable. If $S$
were a $G_\delta$ in $D$, its complement would be a countable
union of compact sets. Their images would be closed sets missing
$Q$, hence nowhere dense, covering $[0,1]\setminus Q$. As $Q$ is
itself meagre, this contradicts the Baire theorem. The image of
$S$ in $A_i$ under the injection above therefore cannot be a
relative $G_\delta$, since its preimage would be a $G_\delta$ in $D$.

Finally $A_i$ has a common lower bound whose first coordinate is
$(I_i,I_i\times\mathbb N)$ and whose second coordinate equals
$\bot_P$ at $i$ and $\top_P$ elsewhere. These lower bounds converge
to $\top_X$. In $R$ every finite requirement eventually holds, and
in $Y$ each coordinate is eventually greatest. Every nonempty open
set contains $\top_X$ and is upper, so it eventually contains the
whole antichain $A_i$ and the point $p_i$. For any $z\ne\top_X$
the nonempty open complement of $\downarrow z$ therefore contains
a tail of $(p_i)$. $\blacksquare$
