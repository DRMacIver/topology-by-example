---
name: Counting regular open sets in spaces of countable spread
kind: general
concerns: {properties: [countable-spread, semiregular, weight-at-most-c]}
status: lean
lean: TopologyByExample.ContinuumPartition.regular_opens
references:
- source: dow-juhasz-2025
  locator: 'Proposition 2.3 and Definition 4.2'
  note: 'The obstruction to a long strongly left separated sequence.'
---
## Statement

Assume the [partition principle at the continuum](../axioms/continuum-partition.md).
Every space of [countable spread](../properties/countable-spread.md) has
at most $\mathfrak c$ [regular open sets](../glossary/regular-open-set.md).

## Proof

Write $I$ for the well-order of the principle. Call a sequence *short*
if its index set is a proper initial segment of $I$. A set of size at
most $\mathfrak c$ admits at most $\mathfrak c$ short sequences. Indeed,
for each initial segment of size $\lambda$ we have
$\mathfrak c^\lambda=2^{\aleph_0\cdot\lambda}\le\mathfrak c$,
and there are just $\mathfrak c$ initial segments.

**Short sequences determining open sets.** Suppose there are points $x_i$
and open neighbourhoods $V_i$ for $i\in I$ such that $\overline{V_i}$
misses all earlier points. For $i<j$ give the pair colour one when
$x_j\in\overline{V_i}$ and colour zero otherwise. An uncountable set
of colour zero would give an uncountable discrete subspace.

Take the cofinal set $S$ from the second alternative. Assign to $x_j$
the open neighbourhood $X\setminus\overline{V_{r(j)}}$, choosing
$r(j)\in S$ with $j<r(j)$. By the
[covering lemma for countable spread](r1-countable-spread-implies-density-at-most-c.md)
there is a countable set $A$ of indices such that the assigned
neighbourhoods for $j\in A$, together with the closure of
$\{x_j:j\in A\}$, cover the sequence.

Take a strict upper bound $k$ of $r[A]$ joined to every member of $r[A]$
in colour one. Then $x_k$ misses all the selected neighbourhoods, and
$V_k$ misses every $x_j$ for $j\in A$. This contradiction rules out
the sequence.

It follows that each open $U$ contains a short sequence such that
every regular open set containing the sequence contains $U$.
Indeed, if the points chosen so far lie in a regular open $T$ failing
to contain $U$, take $V_i=U\setminus\overline T$. This is nonempty
by regular openness of $T$, and its closure misses $T$. Choose
$x_i\in V_i$. The construction must stop before exhausting $I$.

When $U$ is regular open, each $V_i$ is also regular open, so the points
can be chosen from any set meeting all nonempty regular open subsets
of $U$. In particular, if a regular open set $V$ has a subset of size
at most $\mathfrak c$ meeting all its nonempty regular open subsets,
there are at most $\mathfrak c$ regular open subsets of $V$. Distinct
ones have distinct determining sequences.

**Reduction to one open set.** Suppose there are more than $\mathfrak c$
regular open sets. There is a nonempty regular open $B$ such that every
nonempty regular open $V\subseteq B$ contains more than $\mathfrak c$
regular open subsets. Indeed, the union of the regular open sets with
at most $\mathfrak c$ such subsets cannot be dense. Otherwise countably
many of them would have dense union, by applying the covering lemma to
neighbourhoods chosen from the family at each point of the union.
Every regular open set is determined by its trace on that dense union.
The traces on the individual members are themselves regular open, so
this would give at most $\mathfrak c^{\aleph_0}=\mathfrak c$ possibilities.
For $B$ take the complement of the closure of the union.

Thus whenever $|M|\le\mathfrak c$, every nonempty regular open subset
of $B$ contains a nonempty regular open subset disjoint from $M$.

**Choosing marked open sets.** A mark on a nonempty regular open subset
of $B$ is a point in it. Choose a nonempty family $\mathcal H$ of at most
$\mathfrak c$ marked sets, including $B$, with the following property.
For each short sequence of pairs $(C_a,\mathcal F_a)$ of nonempty
countable sets of marks and nonempty countable families of members of $\mathcal H$,
consider the requirements
$$
 z_a\in B\setminus(\overline O\cup\overline{C_a}),
 \qquad z_a\in\overline V\quad(V\in\mathcal F_a),
$$
where $O$ is a nonempty regular open subset of $B$. If a solution
exists, one can take $O\in\mathcal H$ and all $z_a$ among the marks.

To obtain $\mathcal H$, start with one mark on $B$ and iterate through
$I$. At each stage take all data from earlier stages and add one solution
whenever possible, giving $O$ any mark and using the $z_a$ as further
marks on $B$. There are at most $\mathfrak c$ choices of data at each
stage. Every such array of earlier stages is bounded in $I$. Indeed,
let $P$ be the product of a proper initial segment and a countable set.
If $f:P\to I$ were unbounded, enumerate all maps $P\to I$ by $I$.
At each $p\in P$ choose a value in $I$ different from the values at $p$
of all maps indexed below $f(p)$. This is possible since each proper
initial segment has size less than $\mathfrak c$. The resulting map
is missing from the enumeration. Since $I$ has no last element,
all data in the final family are treated during the construction.

**The contradiction.** Write $M$ for all the marks. Choose a nonempty
regular open $O\subseteq B$ disjoint from $M$ and let
$$ W=B\setminus(\overline M\cup\overline O). $$
Every $V\in\mathcal H$ meets $W$. Indeed $V$ has a mark outside $O$,
so $V\setminus\overline O$ is nonempty and regular open. It contains
a nonempty open set disjoint from $M$ and hence from $\overline M$.
Choose a short determining sequence $(d_a)$ in $W$. For each
$V\in\mathcal H$ some $d_a$ lies in $\overline V$, since otherwise
the regular open exterior of $V$ would contain $W$.

Fix $a$. Let $S_a$ be the set of marks lying outside $\overline V$
for some $V\in\mathcal H$ with $d_a\in\overline V$. Assign to each
such mark the exterior of one such $V$. By the covering lemma,
countably many assigned exteriors together with the closure of a
countable $C_a\subseteq S_a$ cover $S_a$. Let $\mathcal F_a$ be the
family of the corresponding $V$. Add the original mark on $B$ to $C_a$
and $B$ to $\mathcal F_a$ to ensure both are nonempty.

The points $d_a$ and the open set $O$ solve the displayed requirements.
Take a solution with a member $O'$ of $\mathcal H$ and marks $z_a$.
By construction $z_a\notin S_a$, so $z_a\in\overline V$ for every
$V\in\mathcal H$ with $d_a\in\overline V$. For some $a$ we have
$d_a\in\overline{O'}$, forcing $z_a\in\overline{O'}$ contrary to the
requirements. $\blacksquare$
