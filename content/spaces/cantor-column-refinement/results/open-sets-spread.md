---
name: Open sets spread over Cantor neighbourhoods
status: lean
lean: TopologyByExample.ColumnRefinementExamples.exists_spread
order: 3
---
## Statement

Let $V$ be open in the refined topology and let $x \in V$. There is an open subset $U$ of the Cantor set with $x \in U$ such that, for every open subset $W$ of the Cantor set meeting $U$ and every small set $E$, the set $V$ meets $W \setminus E$.

## Proof

Choose $U \ni x$ and a small set $F$ for $V$ and $x$ as in the definition of the refined topology. Let $b$ be such that $x$ lies in the column at $b$, or any element of $C$ if $x$ lies in no column. In both cases $V$ contains every point of $U \setminus F$ in the column at $b$. Let $W$ and $E$ be as in the statement. Then $U \cap W$ is a nonempty open subset of the Cantor set and $F \cup E$ is small, so [the column at $b$ meets $(U \cap W) \setminus (F \cup E)$](columns-meet-open-sets.md). A common point lies in $V$ and in $W \setminus E$. $\blacksquare$
