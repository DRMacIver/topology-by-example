---
name: 'Bell’s theorem on $\sigma$-centred orders'
kind: general
status: lean
lean: TopologyByExample.SetTheory.martinsAxiomSigmaCentred_iff_lt_p
references:
  - source: bell-1981-combinatorial-principle
    locator: '§1, especially Theorem 1.2'
    note: 'The argument for the continuum version works at each cardinal below the pseudo-intersection number.'
---
## Statement

For every cardinal $\kappa$, Martin’s axiom at $\kappa$ for $\sigma$-centred preorders
holds if and only if $\kappa$ is less than the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md) $\mathfrak p$.

Here the axiom says that any family of at most $\kappa$ open dense subsets of
a nonempty [$\sigma$-centred](../axioms/martins-axiom-sigma-centred.md) preorder
has a filter meeting all its members. An *open dense set* is an upward closed
set containing an extension of every condition, with larger conditions counted
as extensions. A *filter* is a nonempty downward closed set in which every two
elements have a common extension in the set.

## Proof

*From $\kappa<\mathfrak p$ to a filter.* Fix such a preorder $P$ and a family
of at most $\kappa$ open dense sets. We first reduce the problem to finding
pairwise compatible conditions. Two conditions are *compatible* if they
have a common extension.

Start with one condition. At each of countably many steps, adjoin a common
extension of every finite subset of the current set that has one in $P$.
Also adjoin an extension of every current condition into each prescribed
dense set. The union $Q$ has size at most $\max(\aleph_0,\kappa)<\mathfrak p$,
since [countable families with the strong finite intersection property have
pseudo-intersections](diagonal-pseudo-intersection.md) by taking their finite
intersections. The centred cover restricts to a centred cover of $Q$, since
each finite subset occurs at some stage. The dense sets remain open dense
in $Q$. The downward closure in $P$ of any nonempty directed set meeting the
restrictions is the required filter.

For each $p,q\in Q$ add the set of conditions in $Q$ incompatible with $p$
or with $q$ or extending both, with compatibility now taken in $Q$. This set
is open. It is dense since one can first try to extend with $p$, then try
to extend the result with $q$. A failure at either step puts the current
condition in the set. There are still fewer than $\mathfrak p$ dense sets,
say $(D_i)_{i\in I}$, and $I$ is nonempty. A pairwise compatible set meeting
all of them is directed, by applying the added requirement to any pair of
its members.

*Choosing compatible conditions.* List a cover of $Q$ by nonempty centred
sets as $(C_m)_{m\in\mathbb N}$, allowing repetitions. A state assigns a
condition $p_i$ to each $i\in I$ with all $p_i$ in one $C_m$. From any
state, we construct a sequence of successor states $(p_i^r)_{i\in I}$,
indexed by $r\in\mathbb N$, such that for each $i$,
$$
p_i^r\ge p_i\quad\text{and}\quad p_i^r\in D_i
$$
for all sufficiently large $r$.

For fixed $i$, let $A_i$ consist of pairs $(n,j)$ with $j\le n$ such that
$C_j$ contains an extension of $p_i$ in $D_i$. Any finitely many $p_i$ have
a common extension. Successively extend it into the corresponding $D_i$.
Openness retains all earlier memberships. A $C_j$ containing the result
works for every $n\ge j$, so the $A_i$ have the strong finite intersection
property. Enumerate an infinite pseudo-intersection on this countable set
of pairs without repetition. At its $r$th pair $(n,j)$, choose $p_i^r$ in
$C_j$ satisfying the displayed conditions whenever possible, and any
member of $C_j$ otherwise. Each $i$ has only finitely many failures.

Start with a constant state and iterate these choices along the tree of
finite sequences of natural numbers. For each $i$ the threshold on $r$
above which the two conditions hold is a function on this countably
infinite tree. Since [$\mathfrak p\le\mathfrak b$](pseudo-intersection-number-le-bounding-number.md),
a single function dominates each threshold off finitely many nodes.
Follow the branch that at each node takes the successor indexed by the
value of that function. For each $i$, keep a condition reached after a
successful step from which all later steps for $i$ succeed. It belongs to
$D_i$. Any two retained conditions extend to two entries in one later state,
so they are compatible. This supplies the filter.

*Failure at $\kappa\ge\mathfrak p$.* Take a family $\mathcal F$ of size
$\mathfrak p$ with the strong finite intersection property and no
pseudo-intersection. Use conditions $(s,E)$ with $s\subseteq\mathbb N$ and
$E\subseteq\mathcal F$ both finite. An extension enlarges both entries and
uses only points of $\bigcap E$ for new members of $s$. Conditions with
the same $s$ are centred by taking unions of the second entries.

Require each $F\in\mathcal F$ to occur in $E$ and, for each natural number
$n$, require a member of $s$ greater than $n$. These separate requirements
are open dense by the strong finite intersection property. There are at
most $\kappa$ of them. For a filter meeting them, the union of the first
entries would be infinite. Once a condition includes $F$ in its second
entry, every point of the union outside its first entry belongs to $F$,
by taking common extensions in the filter. This gives the forbidden
pseudo-intersection. $\blacksquare$
