---
name: 'At most $\mathfrak c$ $\theta$-open sets in spaces of countable spread under a partition principle'
kind: general
concerns: {properties: [countable-spread, t2, regular, countable-dimensional]}
status: lean
lean: TopologyByExample.ContinuumPartition.theta_opens
references:
- source: dow-juhasz-2025
  locator: 'Propositions 2.3 and 2.4, Theorem 2.5'
  note: 'Strong right separation and the cardinality and weight bounds.'
axioms: [continuum-partition]
---
## Statement

Assume the [partition principle at the continuum](../axioms/continuum-partition.md).
In a space of [countable spread](../properties/countable-spread.md),
there are at most $\mathfrak c$ sets $U$ such that each $x\in U$
has an open neighbourhood $V$ with $\overline V\subseteq U$.
Such sets are called *$\theta$-open*.

## Proof

Let $I$ be the well-order in the principle. We first rule out a
sequence $(x_i)_{i\in I}$ with open neighbourhoods $V_i$ of $x_i$
such that $\overline{V_i}$ misses every later point. For $i<j$
colour the pair one if $x_i\in\overline{V_j}$, zero otherwise.
An uncountable set of colour zero would give an uncountable discrete
subspace, as the $V_i$ would isolate its points.

In the other case take the cofinal set $S$ supplied by the principle.
Apply the [covering lemma for countable spread](continuum-partition-regular-opens.md)
to $\{x_i:i\in S\}$ with the neighbourhoods $V_i$. There is a countable
$A\subseteq S$ such that
$$
\{x_i:i\in S\}\subseteq
  \overline{\{x_i:i\in A\}}\ \cup\ \bigcup_{i\in A}V_i.
$$
Choose $j$ above $A$ joined to every member of $A$ in colour one.
Then $\overline{V_j}$ contains the first term on the right. Take
$k\in S$ above $j$. The point $x_k$ lies in neither term, a contradiction.

Given a $\theta$-open $U$, choose an open neighbourhood of each point
with closure in $U$. Repeatedly choose a point of $U$ outside the
closures of the neighbourhoods selected so far and add its neighbourhood.
By the preceding argument this must stop at a proper initial segment
of $I$. The selected closures have union $U$.

The complements of these closures are regular open.
There are [at most $\mathfrak c$ regular open sets](continuum-partition-regular-opens.md)
and at most $\mathfrak c$ sequences of them indexed by proper initial
segments of $I$, by the same cardinal calculation. $\blacksquare$
