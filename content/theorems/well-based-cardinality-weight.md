---
name: Bounding the weight of a well-based space by its cardinality
kind: implication
hypotheses: [well-based, cardinality-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.RadialMore.WellBased.weight
---
## Statement

A [well-based](../properties/well-based.md) space of
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md)
has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Fix a point $x$ and a neighbourhood base $\mathcal B$ at $x$ linearly
ordered by inclusion. If $\mathcal B$ has a least member, that member
alone forms a local base. Otherwise, for each point $y$ omitted by
some member of $\mathcal B$, choose one such member $B_y$.

For any $U\in\mathcal B$, choose $V\in\mathcal B$ strictly contained
in $U$ and take $y\in U\setminus V$. Since $B_y$ omits $y$, it cannot
contain $U$. The linear order gives $B_y\subseteq U$. Thus the chosen
sets form a local base of size at most $\mathfrak c$.

Taking interiors of the chosen neighbourhoods at all points gives
an open base of size at most $\mathfrak c\cdot\mathfrak c=\mathfrak c$.
$\blacksquare$
