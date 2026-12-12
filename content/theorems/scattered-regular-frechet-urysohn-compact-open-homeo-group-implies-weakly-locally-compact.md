---
name: Regular scattered Fréchet–Urysohn spaces with a compact-open topological homeomorphism group are weakly locally compact
kind: implication
hypotheses: [scattered, regular, frechet-urysohn, compact-open-homeo-group]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.HomeoGroups.weaklyLocallyCompactSpace_of_scattered_compactOpenHomeoGroup
---
## Statement

Every [regular](../properties/regular.md) [scattered](../properties/scattered.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space with a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

*Reduction to dense isolated points.* Every nonempty open subset of a scattered
space has a point isolated in that subset. As the subset is open, this point is
isolated in the whole space. Thus the isolated points are dense. Also,
[scattered spaces are T₀](scattered-implies-t0.md), so regularity makes the space
[Urysohn](t0-regular-implies-urysohn.md) and hence [Hausdorff](urysohn-implies-t2.md).

We prove the following more general assertion. In a regular Hausdorff Fréchet–Urysohn
space $X$ with dense isolated points, if some point has no compact neighbourhood,
then composition on $\mathrm{Homeo}(X)$ is discontinuous in the compact-open topology.

*A compact set to move.* Let $x$ have no compact neighbourhood. There is a closed
neighbourhood $C$ of $x$ whose complement lies in no compact subset of $X$.
Indeed, otherwise any open cover would have a finite subcover. Choose a member
containing $x$, take a closed neighbourhood of $x$ inside it by regularity and
cover a compact set containing the complement by finitely many more members.
This would make $X$ itself a compact neighbourhood of $x$.

Put $U=\operatorname{int} C$. The isolated points in $U$ have $x$ in their closure,
so some sequence of them converges to $x$. Its terms together with $x$ form a
compact set $L \subseteq U$.

*Two transpositions.* Suppose composition is continuous at the identity pair.
Taking the inverse image of $S(L,U)$ under composition gives two neighbourhoods
of the identity whose product lies in that inverse image. Their intersection
contains a basic neighbourhood
$$
N=\bigcap_{i=1}^n S(K_i,U_i)
$$
of the identity. Thus $K_i \subseteq U_i$ for each $i$ and $g(f(L)) \subseteq U$
for all $f,g \in N$.

Let $K=L \cup \bigcup_{i=1}^n K_i$, which is compact. Take an open neighbourhood
$V \subseteq U$ of $x$ contained in each $U_i$ with $x \in K_i$ and disjoint from
each $K_i$ with $x \notin K_i$. This is possible since each $K_i$ is closed.
Choose a term $a$ of the sequence in $V$. Since $x$ has no compact neighbourhood,
the open set $V \setminus K$ is nonempty and contains an isolated point $b$.
The choice of $C$ gives another nonempty open set $X \setminus (C \cup K)$,
so choose an isolated point $c$ in it.

A transposition of isolated points is a homeomorphism since their singletons
are clopen. The transposition $f$ of $a$ and $b$ belongs to $N$, since both
points lie in $V$ and hence any $K_i$ meeting them has $V \subseteq U_i$.
The transposition $g$ of $b$ and $c$ fixes $K$ pointwise, so also belongs to
$N$. But $a \in L$ and $g(f(a))=c \notin U$, a contradiction. $\blacksquare$
