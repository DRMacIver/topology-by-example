---
name: 'Labelling a tree by successive refinements of an ideal'
kind: general
concerns:
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Direct.tree_of_refinement
---
## Statement

Write $P=\mathbb N^{\mathbb N}$ for
[Baire space](../spaces/baire-space/index.md) and
$\mathbb N^{<\mathbb N}$ for the finite strings of natural numbers.
A *tree* is a set of these strings closed under taking initial
segments. Write $b\mathbin{\upharpoonright}n$ for the first
$n$ terms of $b\in P$. A *branch* through a tree $T$ is a
$b\in P$ with $b\mathbin{\upharpoonright}n\in T$ for every $n$.
A tree with no branch is *well founded*.

For a family $\mathcal I$ of subsets of $D$, a *tree witness*
is an injection $s\mapsto d_s$ from $\mathbb N^{<\mathbb N}$ to
$D$ with both of the following properties.

* For each $b\in P$, the set $\{d_{b\mathbin{\upharpoonright}n}:n\in\mathbb N\}$
  belongs to $\mathcal I$.
* For each tree $T$, the set $\{d_s:s\in T\}$ belongs to the
  [orthogonal](transversal-orthogonal-ideal.md) $\mathcal I^\perp$
  if and only if $T$ is well founded.

Let $D$ be countable and let $a\mapsto A_a$ map $P$ onto a
[Fréchet ideal](transversal-orthogonal-ideal.md) $\mathcal I$ on $D$.
Assume that $\{a\in P:d\in A_a\}$ is closed for each $d\in D$.

Consider a nonempty collection of pairs $(U,K)$ with
$\emptyset\ne U\subseteq P$ and $K\subseteq D$. Suppose it
satisfies the following *refinement condition*. For every pair
$(U,K)$ in the collection, every finite $L\subseteq D$ and every
$n\in\mathbb N$, there are $d\in K\setminus L$, $k\in\mathbb N$
and sets $K_m\subseteq K$ for $m\in\mathbb N$ such that

* for each $m$, the pair $(U',K_m)$ belongs to the collection,
  where
  $$
   U'=\{a\in U:a(n)=k,\ d\in A_a\},
  $$
* if $B_m\subseteq K_m$ and $B_m\in\mathcal I^\perp$ for each
  $m$, then $\{d\}\cup\bigcup_m B_m\in\mathcal I^\perp$.

Then $\mathcal I$ has a tree witness.

## Proof

*Choosing distinct labels.* At each string $s$ we shall keep a
pair $(U_s,K_s)$ from the collection. Give the empty string any
such pair. Process the strings in order of increasing
$$
 |s|+\sum_{j<|s|}s(j),
$$
breaking ties arbitrarily. Every nonempty string follows its
parent. Each string has only finitely many predecessors in this
order, since a bound on the displayed number bounds both the
length and all entries.

At $s$ apply the refinement condition with $n=|s|$ and $L$ the
set of all labels chosen earlier. Use $d$ as the label $d_s$.
Give the child $s^\frown m$ obtained by appending $m$ the pair
$(U',K_m)$. This makes the labels distinct, with $d_s\in K_s$
and all descendant labels in $K_s$ as well.

*Along a branch.* For $b\in P$ choose $a_n\in U_{b\mathbin{\upharpoonright}n}$
at every level $n$. The codes $a_n$ converge to a code $a$,
since the refinement at level $j$ fixes digit $j$ at every
later level. It also requires all later codes to contain the
label chosen at level $j$ in their sets. Closedness of the
membership test puts that label in $A_a$. Thus the set of
branch labels belongs to $\mathcal I$ by heredity.

*Testing a tree.* If $T$ has a branch then its labels contain
an infinite member of $\mathcal I$, so they fail the orthogonal
test. For the converse let $B_s$ consist of the labels of the
strings in $T$ extending $s$, including $s$ itself when $s\in T$.
We have $B_s\subseteq K_s$, and $B_s=\emptyset$ if $s\notin T$.
At a string $s\in T$,
$$
 B_s=\{d_s\}\cup\bigcup_m B_{s^\frown m}.
$$
If $B_s\notin\mathcal I^\perp$, the refinement at $s$ therefore
gives a child with the same failure. Starting with a failure at
the root and continuing in this way produces a branch through
$T$. Hence every well-founded tree passes the test. $\blacksquare$
