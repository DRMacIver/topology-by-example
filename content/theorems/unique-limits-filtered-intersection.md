---
name: A criterion for well-filteredness using unique sequential limits
kind: general
concerns:
  properties: [unique-sequential-limits, compact, well-filtered]
status: lean
lean: TopologyByExample.UniqueLimits.sufficient
---
## Statement

Let $X$ have [unique sequential limits](../properties/unique-sequential-limits.md).
Suppose that in every subspace with at least two points there is a countable
family of nonempty relatively open sets with empty intersection.
Then $X$ is [well-filtered](../properties/well-filtered.md).

## Proof

For any nonempty family of nonempty [compact](../properties/compact.md) sets,
a closed set meeting them all contains a minimal closed set meeting them all.
Indeed, the intersection of a nonempty chain of candidates still meets each
compact set, by the finite intersection property on that set. Apply Zorn's
lemma. If $F$ is minimal and an open set $V$ meets $F$, some member $K$
of the family satisfies $F\cap K\subseteq V$, since $F\setminus V$ misses
at least one member.

First consider a decreasing sequence of nonempty compact sets $K_n$.
Take such a minimal $F$ and choose $x_n\in F\cap K_n$. Every open set
meeting $F$ contains a tail of this sequence. Thus the sequence converges
to every point of $F$. Uniqueness of limits makes $F$ a singleton, so the
$K_n$ have a common point.

Now suppose a filtered family of compact saturated sets has intersection
inside an open set $U$, but every member meets $X\setminus U$. Take a
minimal closed $F\subseteq X\setminus U$ meeting all members. For any
sequence of open sets $V_n$ meeting $F$, choose members $K_n$ with
$F\cap K_n\subseteq V_n$. By filteredness we can choose each $K_n$
after the first to lie inside its predecessor as well. The sets
$F\cap K_n$ are nonempty, compact and decreasing. Their common point
belongs to $F$ and to every $V_n$. By hypothesis $F$ is a singleton.
Its point belongs to the intersection of the family and lies outside
$U$, a contradiction. $\blacksquare$
