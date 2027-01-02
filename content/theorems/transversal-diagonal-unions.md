---
name: 'A countable cover of an orthogonal ideal characterised by diagonal unions'
kind: general
concerns:
  properties: [countable]
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Bipolar.cover_iff
---
## Statement

Let $X$ be countable and let $\mathcal I\subseteq 2^X$ equal its
[double orthogonal](transversal-orthogonal-ideal.md). Suppose
$b\mapsto B_b$ maps [Baire space](../spaces/baire-space/index.md)
$P=\mathbb N^{\mathbb N}$ onto $\mathcal I$ and every
$\{b\mid x\in B_b\}$ is clopen. Let $\mathcal H$ be an ideal on
$X$ containing the finite sets. Thus it is closed under subsets
and finite unions, and it may be $2^X$.

There is an increasing sequence $E_n\in\mathcal H$ such that every
$A\in\mathcal I^\perp$ is contained in some $E_n$ if and only if
no [ultrafilter](../glossary/filter-and-ultrafilter.md) disjoint
from $\mathcal H$ admits
[diagonal unions](transversal-diagonal-alternative.md) for
$\mathcal I^\perp$.

## Proof

*The cover excludes diagonal unions.* If $\mu$ is disjoint from
$\mathcal H$ and $D_n\in\mu$, choose $x_n\in D_n\setminus E_n$.
This is possible since $D_n\notin\mathcal H$. The singletons
$\{x_n\}$ belong to $\mathcal I^\perp$, but their union lies in
none of the $E_n$.

*Excluding diagonal unions gives the cover.* By the
[ultrafilter alternative](transversal-diagonal-alternative.md),
$\mathcal I$ admits diagonal unions along every ultrafilter
disjoint from $\mathcal H$. We use this to construct countably
many members of $\mathcal H$ such that each infinite member of
$\mathcal I^\perp$ meets at least one of them infinitely often.

Build a tree. At a node of level $n$ keep sets $K\subseteq X$,
$W\subseteq P$ and a finite set $L\subseteq X$ satisfying
$$
 \text{for every }B\in\mathcal I\text{ with }B\subseteq K,
 \quad L\cup B\subseteq B_b\text{ for some }b\in W.
$$
Start with $X,P,\emptyset$ at level zero.

*Fixing one digit.* For each $d\in K$, consider all children
satisfying the same condition with
$$
 K'\subseteq K,\qquad W'=\{b\in W\mid b(n)=m\},\qquad
 L'=L\cup\{d\}
$$
for some $m\in\mathbb N$. Every ultrafilter $\mu$ disjoint from
$\mathcal H$ with $K\in\mu$ contains some such $K'$. Indeed, choose
$D_m\in\mu$ witnessing diagonal unions for $\mathcal I$ and
intersect them with $K$. If $K'=D_m$ fails for every matching
digit $m$, choose counterexamples $B_m\in\mathcal I$ inside $D_m$.
As an orthogonal, $\mathcal I$ contains finite sets and is closed
under finite unions. Hence $\{d\}\cup\bigcup_m B_m$ belongs to
$\mathcal I$ and lies in $K$. The parent supplies a code $b\in W$
covering this set together with $L$, contrary to the choice of
$B_{b(n)}$.

*Keeping finitely many children for each $d$.* Finitely many of
their sets $K'$ cover $K$ up to a remainder in $\mathcal H$.
Otherwise $K$, the complements of all these $K'$ and the complements
of all members of $\mathcal H$ have the finite intersection property.
An [ultrafilter extending this family](../glossary/filter-and-ultrafilter.md)
contradicts the preceding step. Keep one such finite list for each
$d\in K$ and record the corresponding remainder. As $X$ is countable,
there are countably many nodes at each level and countably many
remainders in all.

*Following a path.* Suppose an infinite $A\in\mathcal I^\perp$
meets each remainder finitely. Start at the root, keeping $A\cap K$
infinite. Choose $d\in(A\cap K)\setminus L$. Among the finitely
many children kept for this $d$, one has $A\cap K'$ infinite.
Continue there. At each node choose $b\in W$ with $L\subseteq B_b$,
using $B=\emptyset$. These codes converge coordinatewise, since
each step fixes one more digit. Each chosen $d$ lies in all
subsequent $L$, so closedness of its membership test puts it in
the set given by the limit code. The chosen points are distinct.
This contradicts $A\in\mathcal I^\perp$.

*Obtaining containment.* List the remainders, all singletons and
$\emptyset$, repeating $\emptyset$ as needed. Let $E_n$ be the union
of the first $n+1$ sets. Each $E_n$ belongs to $\mathcal H$.

Fix $A\in\mathcal I^\perp$. Every infinite subset of $A$ also
belongs to $\mathcal I^\perp$, so the path argument applies to it.
By the [finite cover lemma](transversal-infinite-hits.md), finitely
many remainders cover all but finitely many points of $A$. Thus
some $E_n$ contains $A$, since the list includes singletons for all
the remaining points.
$\blacksquare$
