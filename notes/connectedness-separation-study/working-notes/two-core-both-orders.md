# Both dispersion sets carry rational traces

This informal argument strengthens the [trace orders](two-core-orders.md)
using [local refinement](two-core-local.md). It has not been
formalized in Lean.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point and $D$ any countable dispersion set, possibly not closed.
After deleting at most one point of $D$, there is a continuous
embedding $e:D\to 2^{\mathbb N}$ of the residual set with the
following property. For every nondegenerate connected subset $C$
of the residual space and **every nonempty clopen** $H$ of
$C\setminus D$,
$$
e(D\cap\overline H^{\,C})\quad\text{has uncountable closure}.
$$
Thus in the lexicographic order of the labels the trace contains
a copy of the rational order. Indeed a subset of Cantor space
with uncountable closure admits four ordered disjoint cylinders
each still containing a part with uncountable closure, by taking
four points of the perfect part inside the closure. Pick a label
in the second cylinder and recurse on the first and fourth, as
in the trace orders argument.

In particular for two disjoint closed cores we may do this for
**both** after at most two punctures, retaining a Polish candidate.
The conclusion is hereditary for connected subsets, so the same
argument works for any finite list by normalizing first. We can
even use one embedding on the union.

## Peeling off totally disconnected closures

Use [finite trace removal](../conjecture-5-impossibility-route.md#3-removing-finite-traces-on-a-dispersion-set)
first, so no nondegenerate connected subset meets $D$ just once.
Write $X,D$ for the residual spaces and $T=X\setminus D$.

For any nonempty relatively closed $W\subseteq T$ there is a
nonempty clopen $P$ of $W$ with totally disconnected closure in
$X$. An isolated point suffices if there is one. Otherwise split
$W$ into two nonempty clopens $U,V$. The
[finite intersection argument](two-core-local.md#finite-intersection-first)
applies to $W$ in place of the whole complement. Here are the
details of this use.

* The closures of any clopen refinements on opposite sides meet
  only in $D$, since $W$ is closed in $T$. The codes, convergent
  intersections and two-colouring in that argument need only a
  countable base on $W$ and the countable list $D$.
* If every pair of nonempty refinements had infinite common trace,
  the resulting colouring would put both colours in each common
  trace. Split each of $U,V$ into two nonempty clopens. For each
  colour take the corresponding half of each side and adjoin all
  points of that colour in the closure of their union. These are
  disjoint connected sets. Indeed a separation must put nonempty
  clopen subpieces from opposite sides on different sides of the
  separation by density of the two halves together. A common trace
  point of the assigned colour prevents this. This contradicts
  biconnectedness.
* Minimize the finite intersection size. If positive, one point
  $p$ of the intersection lies in the closure of every nonempty
  subclopen of the first refinement. Adjoining $p$ to that
  refinement gives a connected set meeting $D$ just once, since
  a clopen side missing $p$ would contradict the closure condition.
  Thus disjoint closures are possible, and at least one must be
  totally disconnected by biconnectedness.

Starting with $T$, remove such a $P$ at every stage, intersecting
remainders at limits. The remainders stay closed in $T$. Each step
loses a basic open set of $T$ meeting the current remainder and
missing the next. Thus the process exhausts $T$ in countably many
steps. We obtain a well-ordered partition $(P_i)$ with
$$
E_i=\overline{P_i}^{\,X}\text{ totally disconnected},\qquad
P_i\text{ clopen in }T\setminus\bigcup_{j<i}P_j.
$$
This works for the prescribed $D$. In contrast with the stronger
finite-union conclusion in the [descent](two-core-descent.md),
we make no claim about total disconnectedness of two pieces together.

## A single labelling

On each $E_i$ use the binary tree of relatively clopen splits from
the [ordering argument](two-core-orders.md#ordering-a-closed-countable-set),
retaining nodes meeting $D$. Each path through a point of $D$
terminates at a countable stage, so only countably many nodes are
needed. Closedness of $D$ is unnecessary here. The two children of
each split are closed in $X$. Separate their traces on $D$ by a
binary coordinate continuous on $D$, using a distance ratio with
threshold omitted on $D$. Collect all these coordinates and add
indicators of a countable clopen base of $D$ to obtain $e$. Such a
base exists by taking balls with radii missing all distances from
their centres in $D$. For finitely many normalized sets use all
their trees, choosing thresholds and base on their countable union.

Fix $C,H$ as above. Every nonempty open subset of $C$ is uncountable
by considering distance from one of its points. In particular
$C\setminus D$ is dense. Take the **first** index $i$ with
$H\cap P_i$ nonempty. Then $L=H\cap P_i$ is clopen in
$C\setminus D$ because $H$ lies wholly in the remainder at stage
$i$. Put $F=\overline L^{\,C}\subseteq E_i$. Every point of $L$
is interior to $F$ in $C$, by relative openness and density of
$C\setminus D$. Consequently every nonempty clopen of $F$ is
uncountable, since it meets $L$. It also meets $D$. Otherwise
it lies in $L$, by relative closedness of $L$, and is therefore
open as well as closed in $C$. This is impossible since $C$ meets
$D$. This direct argument avoids needing $D\cap F$ closed.

Starting with $F$, follow the tree of $E_i$ until the current clopen
piece of $F$ meets both children of a split. Such a split exists
because the piece contains a point of $D$ whose path ends in a
singleton, and until the first split the whole piece survives even
at limit stages. Repeat separately on the two resulting clopens.
Along each infinite binary path the nested closures of the labels
of the $D$-traces intersect by compactness. Distinct paths give
disjoint intersections by the coordinate at their first split.
Thus $e(D\cap F)$ has uncountable closure as required.

The conclusion constrains the closure of each individual clopen
inside $C$. It gives no such bound on the **common** closure of
two complementary clopens, which is the separator relevant to
splitting the space. The two-core question remains open here.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
