---
name: 'Refining open set closures in strongly Choquet spaces of countable spread under PFA'
kind: general
concerns:
  properties: [strongly-choquet, countable-spread, countable-pi-weight]
axioms: [pfa]
status: lean
lean: TopologyByExample.ChoquetSpread.small
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). If $X$ is
[strongly Choquet](../properties/strongly-choquet.md) and has
[countable spread](../properties/countable-spread.md), there is a countable
family $\mathcal D$ of nonempty open sets such that for each nonempty open
$U$ some $D\in\mathcal D$ satisfies $D\subseteq\overline U$.

## Proof

Call an open set $O$ small if such a family exists for the nonempty open
$U\subseteq O$. Suppose $X$ is not small. A maximal disjoint family of
nonempty small open sets is countable by the
[countable chain condition](../properties/countable-chain-condition.md).
Its union cannot be dense, since then the union of the witnessing families
would work for $X$. Thus there is a nonempty open $O$ containing no nonempty
small open set.

**Splitting open sets.** For any countable nonempty family of nonempty open
subsets of $O$ we can find disjoint open $U,V\subseteq O$ each meeting every
member. List the members in a sequence, repeating each entry twice in
succession. Start with $B=O$. At an entry $A$ choose a nonempty open
$W\subseteq A\cap B$ so that $B\setminus\overline W$ still meets every
member, then replace $B$ by this remainder. If the choice failed, the
intersections of all the members with $B$ would witness smallness of
$A\cap B$. The even and odd choices of $W$ give $U$ and $V$ by taking
their respective unions.

**Simultaneous games.** Fix a winning strategy for the second player. For
$i<\omega_1$ recursively choose disjoint open $U_i,V_i\subseteq O$. Write
$V(s)=\bigcap_{j\in s}V_j$ for finite sets of indices, with $V(\varnothing)=X$.
At each $i$ start a tree of finite plays with available region $U_i$.
After each move the available region is the strategy's reply. Allow a
continuation inside each $V(s)$ with $s\subseteq i$ finite whenever it
meets the available region. For each such request choose one marked
point in the intersection and play the intersection with that point.
This gives a countable tree, and along every infinite branch a point lies
in all available regions.

When choosing $U_i,V_i$, use the splitting argument on all nonempty
$W\cap V(s)$ for $s\subseteq i$ finite, where $W$ is $O$ or any available
region at an earlier tree. In particular $U_i$ meets each earlier finite
intersection $V(s)$, by induction on the size of $s$. Every available
region at $i$ meets every finite intersection of later alternatives $V_j$,
by the same induction.

A condition specifies a finite set $s$ of labels and a node at each
$i\in s$, with available region contained in every $V_j$ for $j\in s$
below $i$. Extend by adding labels and continuing plays.

**The chain condition.** We use
[Martin's axiom at $\aleph_1$](../axioms/martins-axiom-aleph-one.md),
which follows from PFA. For an $\omega_1$-sequence of nonempty open sets,
uncountably many terms have the finite intersection property. Indeed, take
a maximal disjoint family of nonempty open sets each meeting just countably
many terms. Choose a term $H$ missing all of them. Every nonempty open
subset of $H$ meets uncountably many terms. Order by inclusion the finite
sets of indices whose terms have intersection meeting $H$. This order
satisfies the countable chain condition, since incompatible conditions
give disjoint nonempty open subsets of $H$. It is dense to include an index
above any given bound. Martin's axiom gives the desired subfamily.

Suppose we have an uncountable antichain of game conditions. Thin by the
$\Delta$-system lemma to supports with a common root, equal plays there
and disjoint remainders $s_\alpha$ of the same size $k$. Arrange them for
$\alpha<\omega_1$ so that the labels of each remainder exceed all labels of
earlier supports. This is possible since each countable initial segment meets
only countably many remainders.

For each $\alpha$ list its $k$ remaining available regions and intersect
each with $V(s_{\alpha+1})$. The resulting $k$ open sets are nonempty.
Apply the preceding consequence of Martin's axiom successively in the
$k$ coordinates. There are $\alpha+1<\beta$ such that the corresponding
open sets for $\alpha$ and $\beta$ intersect in each coordinate. In
particular every remaining region at $\beta$ meets $V(s_{\alpha+1})$.
Continue each such play one step into this intersection. The resulting
plays combine with those at $\alpha+1$ to give a common extension,
a contradiction.

**Finishing the plays.** It is dense to include a label above any given
bound, by starting a sufficiently late tree and continuing into the
alternatives for the existing support. For each $i$ and $n$ it is also
open dense either to make the play at $i$ at least $n$ moves long or to
preclude every extension containing $i$. Martin's axiom gives a directed
family meeting all these requirements. Its active labels are unbounded
in $\omega_1$. At each active $i$ the compatible histories give a branch,
hence a point $x_i\in U_i$. For each earlier active $j$, directedness gives
a condition containing both labels, so $x_i\in V_j$ and
$x_i\notin\overline{U_j}$.

Thus no countable subfamily of the active $U_i$ has closures covering their
union. This contradicts
[almost hereditary Lindelöfness under PFA](pfa-countable-spread-almost-hereditarily-lindelof.md).
$\blacksquare$
