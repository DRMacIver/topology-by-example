---
name: 'Properness for the ideal of countable sections over an arbitrary nonempty set'
kind: general
concerns:
  spaces: [baire-space, cantor-set]
status: lean
lean: TopologyByExample.IdealForcing.Representation.countable_section_proper
---
## Statement

Put $X=\mathbb N^{\mathbb N}$, $Y=2^{\mathbb N}$ and $Z=X\times Y$.
For $S\subseteq X$ let $J_S$ consist of all subsets of Borel sets
$B\subseteq Z$ for which the section $B_x=\{y:(x,y)\in B\}$
is countable at every $x\in S$. A Borel set is *positive* for $J_S$
exactly when some section over $S$ is uncountable.

If $S$ is nonempty, the [forcing](../glossary/forcing.md) $P$ of
positive Borel sets preordered by $p\le q$ when $p\setminus q\in J_S$
is proper, in the following sense.

A subset of $P$ is *dense open* if every condition has a refinement
in it and it is closed under further refinement. Given any family
$\mathcal D$ of dense open subsets, there is an operation on finite
lists from the disjoint union $P\sqcup\mathcal P(P)$ with values in
that union satisfying the following. If a countable subset $M$ is
closed under the operation and $p\in M\cap P$, there is $q\le p$
such that for every $D\in M\cap\mathcal D$ and $r\le q$, some
$d\in M\cap D$ has a common refinement with $r$.

## Proof

Adjoin $P$ itself to $\mathcal D$. For each $p,D$ choose two disjoint
compact positive subsets of $p$ belonging to $D$, both in a single
fibre over $S$. Indeed choose $d\in D$ with $d\le p$.
Then $d\cap p$ is positive since $d\setminus p$ is small. An
uncountable section over $S$ of this intersection contains a
[copy of Cantor space](uncountable-borel-contains-cantor.md).
Split it by the first bit in the copy. Both pieces refine $d$ and
belong to $D$. Let the operation return the first piece on the list
$(p,D)$, the second on $(D,p)$ and $P$ on all other lists.

Given $M,p$ as above, $P\in M$ by the empty list. Start with the
first piece for $(p,P)$. Enumerate the enlarged family in $M$,
allowing repetitions. At each step replace every current compact set
by its two chosen pieces for the next dense open set. All pieces
belong to $M$. Let $q$ be the intersection of the successive finite
unions. This is a compact subset of $p$ in one fibre over $S$.
Each binary branch supplies a point of $q$ by compactness, and
different branches supply distinct points by disjointness. Hence
$q$ is positive.

If $r\le q$ then $r\cap q$ is positive. For each listed $D$ it is
covered by finitely many pieces in $M\cap D$, so its intersection
with one of them is positive. This intersection is a common refinement
as required. $\blacksquare$
