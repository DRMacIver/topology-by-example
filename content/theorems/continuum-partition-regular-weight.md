---
name: 'Weight of regular hereditarily Lindelöf spaces under a partition principle'
kind: implication
hypotheses: [hereditarily-lindelof, regular]
conclusion: weight-at-most-c
axioms: [continuum-partition]
status: lean
lean: TopologyByExample.ContinuumPartition.regular
lean_proof: "@TopologyByExample.ContinuumPartition.regular X t h1 a1 h2"
references:
- source: dow-juhasz-2025
  locator: 'Proposition 2.3, Corollary 2.6 and Definition 4.2'
  note: 'The corollary treats regular Hausdorff spaces of countable spread. Here hereditary Lindelöfness allows a direct argument without a separation assumption on the points.'
---
## Statement

Assume the [partition principle at the continuum](../axioms/continuum-partition.md).
Every [regular](../properties/regular.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space has
[weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

Suppose $X$ has larger weight. Using the well-order $I$ of the principle,
choose $x_i\in X$ with an open neighbourhood $V_i$ whose closure misses
all earlier points. Indeed, if the earlier points formed a dense set $D$,
then the regular open sets would form a base of size at most
$2^{|D|}\leq\mathfrak c$, since each regular open set $U$ equals
$\operatorname{int}\overline{U\cap D}$. Thus a point can be chosen outside
the closure of $D$, and regularity gives $V_i$.

For $i<j$ give the pair colour one if $x_j\in\overline{V_i}$ and colour
zero otherwise. An uncountable set of colour zero would give an
uncountable discrete subspace, with the $V_i$ isolating its points.

In the second alternative let $S$ be the set provided by the principle.
The sets $X\setminus\overline{V_i}$ for $i\in S$ cover the whole
sequence, since for each term there is a later index in $S$.
Take a countable subcover with indices in $A\subseteq S$. The principle
gives a strict upper bound $j$ of $A$ with $x_j\in\overline{V_i}$ for
every $i\in A$, a contradiction. $\blacksquare$
