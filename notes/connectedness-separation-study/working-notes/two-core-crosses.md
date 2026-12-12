# Clopen regions from opposite cores

This is an informal two-core reduction. The
[local refinement argument](two-core-local.md) treats two clopens of
the same complement. With opposite complements there is a different
alternative, and the two possibilities below need not be exclusive
for different choices of subspace.

Let $X$ be a nontrivial Polish biconnected space without a dispersion
point and let $A,B$ be disjoint closed countable dispersion sets.
First [normalize the finite traces](../conjecture-5-impossibility-route.md#3-removing-finite-traces-on-a-dispersion-set)
on each core, deleting at most one point of each. Every nondegenerate
connected subset now meets each core infinitely, since the second
deletion preserves the first conclusion. Use $X,A,B$ for the residual
space and cores throughout.

Write $T_A=X\setminus A$ and $T_B=X\setminus B$. Both spaces are open,
crowded and totally disconnected. Consider nonempty clopens $U$ of
$T_A$ and $V$ of $T_B$.

* Either for **every** such pair one can take nonempty clopens inside
  them with disjoint ambient closures,
* or there is a closed subspace $Y$ of $X$ of the following form.
  It is a nontrivial Polish biconnected space without a dispersion point,
  covered by two closed totally disconnected sets $M,N$ with nonempty
  interiors. Every nonempty relatively clopen $P$ of $M$ meets every
  nonempty relatively clopen $Q$ of $N$. Each $P\cup Q$ is itself a
  closed candidate and remains connected after any compact countable
  deletion. The two relative boundaries $S=\partial_Y M\subseteq A$
  and $R=\partial_Y N\subseteq B$ disperse $Y$.

In the second case, $Y$ has infinitely many pairwise disjoint closed
countable **dispersion sets**. There is also a test on every connected
subset of $Y$, including ones avoiding large portions of either boundary.

## Obtaining the closed cover

Disjoint open sets here already have disjoint closures if one is clopen
in $T_A$ and the other in $T_B$. Any common closure point would belong
to both boundaries, hence to $A\cap B$. If the first alternative fails,
fix $U,V$ such that every pair of nonempty clopen refinements meets.

The [local refinement argument](two-core-local.md) now has no exceptional
point for either core. Such a point would give a nondegenerate connected
subset meeting the core just once. Shrink $U$ and $V$ separately to
nonempty clopens with totally disconnected ambient closures $M,N$.
The intersection property survives. Set $Y=M\cup N$. For $P,Q$ as
in the statement, $P\cap U$ and $Q\cap V$ are nonempty by density,
and clopen in the respective complements since $M\cap T_A=U$ and
$N\cap T_B=V$. Hence $P,Q$ meet, even in $U\cap V$.

A separation of $P\cup Q$ would give a nonempty clopen piece of $P$
and one of $Q$ on opposite sides. Indeed, if no such pieces existed,
every point of $P$ would be on the same side as every point of $Q$.
Thus $P\cup Q$ is connected. Each of $P,Q$ contains a nonempty open
subset of $X$, so each splits into nonempty clopens. Given any point,
choose one subclopen of each missing that point. Their union witnesses
that the point does not disperse $P\cup Q$. Closedness gives Polishness
and biconnectedness is inherited.

## Compact countable deletions

If $K\subseteq P\cup Q$ is compact countable, every nonempty relatively
clopen $C$ of $P\setminus K$ contains a nonempty clopen of $P$.
Indeed its closure in $P$ is totally disconnected and normal. The part
in $K$ is compact countable and proper, so by the
[compact countable transversal theorem](../../../lean/TopologyByExample/Wip/Conj5CompactCountableTransversal.lean)
some nonempty clopen of this closure avoids $K$. That clopen is closed
in $P$ and open there since it lies in $C$, open in $P$. The same
holds for $Q$. Both punctured parts are nonempty by Baire category in
$X$. Their nonempty relative clopens therefore still meet across the
two parts. The same separation argument proves connectedness.

## Where a connected subset must go

The boundary $S$ lies in $A$ because $U$ is open and dense in $M$ and
$M\setminus U\subseteq A$. Similarly $R\subseteq B$. Both lie in
$Z=M\cap N$, since $Y\setminus N$ is open and contained in $M$ and
conversely. Deleting $S$ splits $Y$ into the interior of $M$ and the
complement of $M$, totally disconnected subsets of $M$ and $N$
respectively. Likewise for $R$.

For **every** pair $P,Q$ as above the closed countable set
$$
D(P,Q)=(S\cap P)\cup(R\cap Q)
$$
disperses $Y$. Indeed $\partial_Y P=S\cap P$ since $P$ is clopen
in $M$, and similarly for $Q$. A nondegenerate connected subset
avoiding $D(P,Q)$ must avoid $P$ altogether since it cannot lie
inside $P$ or cross its boundary. Likewise it avoids $Q$, contradicting
biconnectedness with the connected $P\cup Q$.

Equivalently, every nondegenerate connected $C\subseteq Y$ satisfies
at least one of the following conditions.

* $C\cap S$ meets every nonempty clopen of $M$.
* $C\cap R$ meets every nonempty clopen of $N$.

Taking disjoint sequences $P_i$ and $Q_i$ by successive splitting gives
pairwise disjoint $D(P_i,Q_i)$ since $S$ and $R$ are disjoint. Each is
noncompact by the compact deletion result applied to $Y$.

## Testing dispersion sets in the opposite direction

For a dispersion set $D\subseteq S\cup R$ of $Y$ there is a dual
necessary condition, with the roles of $M$ and $N$ exchanged.

* $D\cap S$ meets every nonempty clopen of $N$, or
* $D\cap R$ meets every nonempty clopen of $M$.

In fact $(P\cap U)\cup(Q\cap V)$ is connected. Its two parts are
clopen in $T_A,T_B$ respectively and all their nonempty subclopens
meet across the two parts, so the same separation proof applies.
The first part misses $S$ and the second misses $R$. Thus $D$ meets
$R\cap P$ or $S\cap Q$ for every $P,Q$, as required. The same test
works for a separator in $S\cup R$ whose complement is allowed to
have a dispersion point in each nondegenerate component, since
the displayed connected union itself has no dispersion point by
passing to smaller subclopens.

## The overlap

Each of $S,R$ meets every nonempty clopen of $Z$. For suppose $L$ is
such a clopen missing $S$. Then $L$ is closed in $N$ and open there,
since $L$ lies in the interior of $M$ relative to $Y$ and is open in
$M\cap N$. Thus $L$ meets every nonempty clopen of $M$. Now
split $M$ into two nonempty clopens and shrink $L$ to its
nonempty intersection with one of them. The shrunken set is still
clopen in $Z$ and still misses $S$, so is again clopen in $N$,
contradicting disjointness from the other clopen of $M$. Exchange
$M,N$ for the assertion about $R$.

Every nonempty clopen $L$ of $Z$ is uncountable. Indeed $U\cap V$
is dense in $Z$. A point of $Z$ belongs to at least one of $U,V$
since $A,B$ are disjoint, and the other set accumulates there.
Hence $L$ contains a nonempty open subset of $X$. Applying the
compact countable transversal theorem in $L$ gives noncompactness
of both $S\cap L$ and $R\cap L$.

There is a further localization to $P\cap Q$. In $P\cup Q$ the
boundary of $P$ is exactly $S\cap P\cap Q$. Inclusion from left to
right follows by taking the closure of $Q\setminus P$. For the reverse
inclusion, every point of $S\cap P\cap Q$ is approached by points of
$N\setminus M$, eventually in $Q$ since $Q$ is open in $N$. Likewise
the boundary of $Q$ there is $R\cap P\cap Q$. These two sets each
disperse $P\cup Q$. The proof gives no such conclusion for $Y$ itself
when $P,Q$ are proper. Indeed the dual test rules it out, since the
first set misses $N\setminus Q$ and the second misses $M\setminus P$.

Neither the existence of the closed cover nor the case of disjoint
refinements for every pair is settled here.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
