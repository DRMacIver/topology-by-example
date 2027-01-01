---
name: 'With Polish families of converging sets, $\alpha_4$ gives countable tests for convergence'
kind: general
concerns:
  properties: [alpha-1, alpha-4, polish]
status: lean
lean: TopologyByExample.Alpha.SelectsOn.countablyTested_of_four_positive
---
## Statement

Fix $x$ in a space $X$ and $D\subseteq X$. Say that a set *converges*
to $x$ if each neighbourhood of $x$ misses only finitely many of its
points. Say that an $\alpha$-condition holds at $x$ on $D$ if the
selection problem can be solved there for all input rows contained
in $D$.

Suppose [$\alpha_4$](../properties/alpha-4.md) holds at $x$ on $D$.
Let $P$ be [Polish](../properties/polish.md) and let $(C_p)_{p\in P}$
be a family of subsets of $X$ with the following properties.

* Each $C_p$ converges to $x$.
* For every $z\in D$ the set $\{p:z\in C_p\}$ is open in $P$.
* Every countable subset of $D$ converging to $x$ is contained in
  some $C_p$.

Then there is a sequence $(E_n)$ of sets such that for all $A\subseteq D$,
$$
 A\text{ converges to }x
 \quad\Longleftrightarrow\quad
 A\cap E_n\text{ is finite for every }n.
$$
Here $D$, the $C_p$ and the sets $A$ in the conclusion may all be
uncountable.

## Proof

The argument first uses $\alpha_4$ to give a way of combining countably
many converging sets near an ultrafilter. We then refine the parameter
space in stages. At each stage finitely many parts of $D$ suffice,
apart from one set that can serve as a test.

Call a subset of $D$ a *test* if it meets each converging subset of
$D$ in a finite set. The tests form an ideal $\mathcal I$.
Write $C(V)=\bigcup_{p\in V}C_p$.

*Choosing the parameter space.* The empty set in the third
hypothesis ensures $P$ is nonempty. We may therefore use
[Baire space](../spaces/baire-space/index.md) $\mathbb N^{\mathbb N}$
as the parameter space by taking a continuous surjection onto $P$.

Indeed, fix a complete metric on $P$. Starting with $P$, cover each
nonempty closed set at level $n$ by a sequence of nonempty closed
subsets of diameter at most $2^{-n}$. Use intersections with small
closed balls centred on a countable dense set, omitting empty
intersections and repeating sets if necessary. Each branch has a
unique common point by completeness. Every point follows some
branch, and shrinking diameters give continuity. Pulling back the
family along this surjection preserves all three conditions.

*Combining converging sets.* Let $\mu$ be an
[ultrafilter](../glossary/filter-and-ultrafilter.md) on $D$ disjoint
from $\mathcal I$. In membership statements for $\mu$ we intersect
sets with $D$. We shall find decreasing $Y_n\in\mu$ such that
$$
 A_n\subseteq Y_n,\qquad A_n\text{ converges to }x\text{ for every }n
 \quad\Longrightarrow\quad
 \bigcup_n A_n\text{ converges to }x.
$$

There is no countable cover of $P$ by sets $V_n$ with
$C(V_n)\notin\mu$. Otherwise
$D\setminus\bigcup_{i\le n}C(V_i)\in\mu$ contains a countably infinite
row converging to $x$, by the definition of a test. Apply $\alpha_4$
to these rows. The countable converging answer lies inside some $C_p$.
If $p\in V_i$, this answer misses every row from $i$ onwards,
a contradiction.

Remove the union of all open sets covered by countably many such
$V$. By second countability the removed part itself has such a cover.
The remaining closed set $K$ is nonempty, and every nonempty relatively
open $V\subseteq K$ satisfies $C(V)\in\mu$. Indeed, if one failed,
it and the removed part would cover an ambient open set meeting $K$.

List a base of nonempty open sets in $K$ as $(V_i)$, repeating
members if the base is finite.
Take $Y_n=D\cap\bigcap_{i\le n}C(V_i)$.
For a neighbourhood $U$ of $x$, some $C(V_i)$ has only finitely
many points in $D\setminus U$. To see this, each
$C_p\cap(D\setminus U)$ is finite. Over $p\in K$ their union is
countable, since by open membership it is already attained over a
countable dense subset of $K$. For each finite subset $F$ of this
union the set
$$
 \{p\in K:C_p\cap(D\setminus U)\subseteq F\}
$$
is closed. These countably many closed sets cover $K$, which is
closed in Baire space, hence completely metrizable. By the
[Baire category theorem](completely-metrizable-implies-baire.md)
one contains a $V_i$.
Now the union of the $A_n$ with $n\ge i$ has only finitely many
points outside $U$, and the finitely many earlier sets contribute
only finitely many more. This proves the claim.

*Finite subdivisions.* Say that $V\subseteq P$ suffices on $S\subseteq D$
when every countable converging subset of $S$ lies inside some $C_p$
with $p\in V$. Suppose $\bigcup_n W_n$ suffices on $S$.
Then there is a finite family of subsets $S_j\subseteq S$ covering
$S$ except for a test, such that on each $S_j$ one of the $W_n$
suffices.

Indeed, if no such family exists, extend to an ultrafilter $\mu$
the family consisting of $S$, the complements of the tests and the
complements of all subsets of $S$ on which one $W_n$ suffices.
These sets have the finite intersection property by the assumed
failure. Take $Y_n$ as above. For each $n$, $S\cap Y_n\in\mu$, so
$W_n$ does not suffice there. Choose a countable converging
$A_n\subseteq S\cap Y_n$ witnessing this. Their union is a countable
converging subset of $S$. Thus it lies in some $C_p$ with $p\in W_n$
for some $n$, contradicting the choice of $A_n$.

*Recording the tests.* Start with $(D,P)$. In a pair $(S,V)$ under
consideration, $V$ is a basic cylinder that suffices on $S$.
At step $n$ we can prescribe any $z\in S$ and still use just
$V\cap\{p:z\in C_p\}$, since one may add $z$ to any countable
converging subset of $S$. Cover this nonempty open set by a
sequence of cylinders fixing coordinate $n$, with repetitions
if necessary.
By the finite subdivision result, finitely many pairs $(S_j,V_j)$
with these cylinders suffice to cover $S$ except for a test.

We need these choices available for every $z$, even when $S$ is
uncountable. For each possible finite collection of cylinders
admitting such a subdivision, retain just one subdivision using it.
Any prescribed point appearing in every code in those cylinders
still appears for the retained choice. There are only countably many
finite collections of cylinders. Record the missed part of $S$ for
each retained subdivision and continue with all its pairs.
This gives only countably many tests over all steps. If there are
only finitely many, pad the list with empty tests.

*Why the tests suffice.* Suppose $A\subseteq D$ meets all the recorded
tests finitely but $A\setminus U$ is infinite for some neighbourhood $U$
of $x$. Starting with $(D,P)$, keep $S\cap(A\setminus U)$ infinite.
Choose a fresh point $z$ in this intersection and take a retained
subdivision prescribing $z$. Some $S_j$ still meets $A\setminus U$
infinitely, since the missed part meets $A$ only finitely.
Continue with that pair. The nested cylinders fix successive
coordinates and hence have a common parameter $p$. Then $C_p$
contains every chosen point, contradicting convergence to $x$.
$\blacksquare$

## Consequence for the strongest selection property

In particular [$\alpha_1$](../properties/alpha-1.md) holds at $x$
on $D$. Delete the first $n+1$ tests from row $n$ and take the union.
Each row loses only finitely many points, and each test meets only
finitely many of the remainders, each in finitely many points.
Thus the union converges. $\blacksquare$

See also the [exact characterisation by disjoint tests](alpha-positive-disjoint-tests.md).
