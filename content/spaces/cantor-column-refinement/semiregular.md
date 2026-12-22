---
value: false
status: lean
lean: TopologyByExample.ColumnRefinementExamples.not_semiregular_cantorColumn
---
## Proof

Let $x$ be a point in the range of $d$. The set $E = R \setminus \{x\}$ is countable, hence small, and [small sets are closed and discrete](results/small-sets-closed-discrete.md). So $C \setminus E$ is an open neighbourhood of $x$. We show that it contains no regular open neighbourhood of $x$.

Suppose that $V$ is regular open with $x \in V \subseteq C \setminus E$. Since $x$ lies in no column, $V$ contains $U \setminus F$ for some open subset $U \ni x$ of the Cantor set and some small set $F$. We show that $U \subseteq \overline{V}$. Let $y \in U$ and let $W \ni y$ be open in the refined topology. The [spreading of open sets](results/open-sets-spread.md) for $W$ and $y$ gives an open subset $U' \ni y$ of the Cantor set, which meets $U$ in $y$. So $W$ meets $U \setminus F \subseteq V$.

The set $U$ is open in the refined topology, so $U$ lies in the interior of $\overline{V}$, which is $V$. The Cantor set has no isolated points, so $U \setminus \{x\}$ is a nonempty open subset of it and contains some $r \in R$. Then $r \in V \cap E$, a contradiction. $\blacksquare$
