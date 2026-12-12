# A countable diagonal rules out exact ultrafilter restoration

This is an informal proof. It rules out the second case of the
[restoration dichotomy](two-core-restoration.md), leaving the case of
infinitely many disjoint separators inside each core. It does not
resolve the two-core question.

## A lemma about bases of free ultrafilters

Let $D$ be countably infinite and $\mathcal U$ a free ultrafilter on $D$.
Let $P$ be any second-countable space, and associate $S_p\in\mathcal U$
to each $p\in P$. Suppose every member of $\mathcal U$ contains some
$S_p$. There is a convergent sequence in $P$ for which the intersection
of the associated sets, including the set at the limit, is finite.
No continuity of the assignment is needed.

For every nonempty basic open $V$ form $I_V=\bigcap_{p\in V}S_p$.
Split all infinite $I_V$ simultaneously into two colours. This is possible
by choosing two fresh points for each in a countable enumeration.
One colour belongs to $\mathcal U$. Take $p$ with $S_p$ contained in
that colour. Every basic neighbourhood of $p$ has finite $I_V$.

Take a decreasing basic neighbourhood base $V_j$ at $p$. The finite
sets $I_{V_j}$ are increasing. Enumerate $D\setminus I_{V_0}$ as
$d_0,d_1,\ldots$. For each $n$ choose the largest $j\le n$ with
$d_n\notin I_{V_j}$. This $j$ tends to infinity, since for each fixed
$k$ only finitely many $d_n$ lie in $I_{V_k}$. Choose $p_n\in V_j$
with $d_n\notin S_{p_n}$. Then $p_n\to p$ and the common intersection
is contained in $I_{V_0}$.

## Application to clopen partitions

Suppose $X$ is a candidate, $D$ a countable dispersion set, and
$T=X\setminus D$. Assume the exact rule for $C\subseteq D$:
$T\cup C$ is connected for $C\in\mathcal U$, and totally disconnected
otherwise. The dense space $T$ has no isolated points.

For a nontrivial clopen partition $H,K$ of $T$ let
$$
S(H,K)=\overline H^X\cap\overline K^X\subseteq D.
$$
This set separates $X$. Thus it belongs to $\mathcal U$, since
otherwise $X\setminus S(H,K)$ would be connected. These sets are
cofinal under inclusion. For $B\in\mathcal U$, take a nontrivial clopen
partition of the totally disconnected $X\setminus B$ and restrict to
$T$. Both sides survive by density, and their closures can meet only
in $B$.

Code the partitions in a second-countable parameter space. Fix a
countable base of $T$ and code each side by a binary sequence selecting
basic opens whose union is that side. Take the subspace of pairs that
code nontrivial clopen partitions. Evaluation of the side of a point
is jointly continuous on this subspace times $T$. Indeed, each of the
two membership relations is open by the selected basic open witnessing
membership. No definability of the parameter subspace is required.

Apply the lemma to these codes and supports. Denote the limiting
partition by $H,K$ and the sequence by $H_n,K_n$. Choose $x\in H$ and
$y\in K$. We want them on opposite sides at every index. Simply
discarding a finite prefix might enlarge the common intersection.
Instead, before applying the lemma, include in every basic neighbourhood
two fixed nonempty basic open sets certified on opposite sides, by
requiring one selected bit in each code. Such neighbourhoods form a
base. Thus $V_0$ in the proof of the lemma provides the desired $x,y$
simultaneously for the entire sequence and its limit.

Now
$$
H_* = H\cap\bigcap_n H_n,\qquad K_* = K\cap\bigcap_n K_n
$$
are nonempty and clopen in $T$. Closedness is immediate. For openness,
at each point in $H_*$ joint continuity at the limiting code gives
one neighbourhood lying in every sufficiently late $H_n$ and in $H$.
Intersect with the finitely many earlier sides. The same holds for $K_*$.

Each of $\overline{H_*}^X$ and $\overline{K_*}^X$ has large trace on
$D$, since the trace contains the support of the partition given by
that clopen and its complement. But their common trace is contained
in $S(H,K)\cap\bigcap_n S(H_n,K_n)$, which is finite. This contradicts
freeness. In particular the contradiction does not require connectedness
of the two closures or closedness of $D$.

## Scope

For a candidate with disjoint closed countable cores, the restoration
dichotomy now gives a co-countable candidate in which each inherited
core contains infinitely many pairwise disjoint separators. The one-set
test there applies to any specified countable dispersion set, even if
it is not closed.

The proof uses connectedness of the **whole** positive restoration to
show that every clopen support is large. The
[earlier alternative](../conjecture-5-impossibility-route.md#17-two-disjoint-countable-cores-or-a-free-ultrafilter)
giving merely a nondegenerate component on the positive side is not
excluded by this argument. The exact case would, in particular, follow
from the [P-point reduction](../conjecture-5-impossibility-route.md#19-a-pseudointersection-controls-one-component-limit)
in that alternative. Thus if that branch occurs, its ultrafilter cannot
be a P-point.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
