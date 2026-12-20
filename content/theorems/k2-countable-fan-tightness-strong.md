---
name: Strong fan tightness in compactly generated spaces
kind: implication
hypotheses: [k2-space, countable-fan-tightness]
conclusion: countable-strong-fan-tightness
status: lean
lean: TopologyByExample.FanTightness.strong_of_compactlyGenerated
---
## Statement

Every [compactly generated space](../properties/k2-space.md) with
[countable fan tightness](../properties/countable-fan-tightness.md) has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Let $x\in\overline{A_n}$ for every $n\in\mathbb N$. We want to select
one point from each $A_n$ so that $x$ lies in the closure of the selected
points. If $x\in\overline{\{a\}}$ for some $a\in A_n$, choose that point
and complete the selection arbitrarily. Henceforth suppose no such point
exists.

**A compactness argument.** We first show that for a sequence $(u_n)$
in a compact space $K$ and a continuous map $f:K\to X$, some $y\in f[K]$
lies in the closure of $\{f(u_n):n\in S_j\}$ for each of a sequence of
pairwise disjoint index sets $S_j$.

Use coordinates $(j,t)\in\mathbb N\times\mathcal P(\mathbb N)$.
Assign to each $n$ a string of zeros and ones on these coordinates so
that every finite prescription occurs. Indeed, encode the coordinates
by distinct infinite binary sequences. For each length $m$ and each
set of binary words of length $m$, take the string that assigns a one
precisely to coordinates whose codes begin with one of these words.
There are countably many such strings, and sufficiently long prefixes
distinguish any finitely many codes.

Say $z\in K$ realizes a string if for every finite set of coordinates
$z$ lies in the closure of the $u_n$ whose strings agree there with
that string. Compactness gives a realization of each string, since the
closed sets for finitely many prescriptions contain the closed set for
their union.

Starting with $K_0=K$, we construct decreasing nonempty closed sets
$K_j$ in which we can realize every string that is identically one in
rows before $j$. Let $D_j$ consist of the points of $K_j$ realizing
such a string with at most countably many ones in row $j$, and put
$K_{j+1}=\overline{D_j}$. For any string identically one through row
$j$, each finite prescription can be met in $D_j$ by turning all
unprescribed entries in row $j$ to zero. Compactness of $K_{j+1}$
therefore gives the required simultaneous realization.

Choose $z\in\bigcap_j K_j$ and set $y=f(z)$. For each $j$,
$y\in\overline{f[D_j]}$. By
[countable tightness](countable-fan-tightness-implies-countable-tightness.md)
we can retain countably many points of $D_j$ whose images still have
$y$ in their closure. Choose a witnessing string for each retained point.
Some column $t_j$ has a zero in row $j$ in all these strings, since
there are uncountably many columns. Let $S_j$ consist of the indices
whose strings have a zero at $(j,t_j)$ and a one at $(i,t_i)$ for each
$i<j$. These sets are disjoint. The corresponding $u_n$ have every
retained point of $D_j$ in their closure. Continuity gives the claim.

**Finding selections near $x$.** Fix an open neighbourhood $U$ of $x$.
By countable fan tightness choose finite $B_n\subseteq A_n\cap U$
with $x\in\overline{\bigcup_n B_n}$. The set
$$
E=(X\setminus U)\cup\bigcup_n\bigcup_{b\in B_n}\overline{\{b\}}
$$
is not closed, since it omits $x$ but has $x$ in its closure. Compact
generation gives a continuous map $f:K\to X$ from a compact Hausdorff
space and $p\in\overline{f^{-1}[E]}\setminus f^{-1}[E]$. Take a compact
neighbourhood $L$ of $p$ contained in $f^{-1}[U]$.

Infinitely many different indices $n$ supply a point $b\in B_n$ with
$\overline{\{b\}}\cap f[L]\ne\varnothing$. Otherwise a finite union
of these closed sets would contain $f[L]\cap E$ and hence $f(p)$.
Choose distinct such indices $n_k$, corresponding $b_k\in B_{n_k}$
and $u_k\in L$ with $f(u_k)\in\overline{\{b_k\}}$. Apply the compactness
argument on $L$. It yields $y\in U$ approached by the $b_k$ along
infinitely many disjoint sets of indices, since any closed set containing
$b_k$ contains $f(u_k)$. Complete the choice $a_{n_k}=b_k$ arbitrarily.

Thus $x$ lies in the closure of the set of points $y$ for which some
selection $(a_n)$ approaches $y$ along infinitely many disjoint index
sets. For each such $y$, that selection converges to $y$ along infinitely
many distinct ultrafilters on the indices. Indeed, on each index set
the inverse images of neighbourhoods of $y$ have the finite intersection
property, so they extend together with that set to an ultrafilter.

**Combining selections.** Partition the indices into infinitely many
infinite blocks and repeat the preceding argument on each block. From
the resulting sets of points $y$, countable fan tightness lets us retain
finitely many per block with $x$ in the closure of their union.

Within each block assign distinct witnessing ultrafilters to its finitely
many retained points. Choose pairwise disjoint sets belonging to the
respective ultrafilters by separating each pair by complementary sets
and intersecting the finitely many choices for each point. On these
disjoint sets use the corresponding selections, and fill the remaining
indices arbitrarily. Each retained point is still an ultrafilter limit
of the combined selection, so its closure contains $x$. $\blacksquare$
