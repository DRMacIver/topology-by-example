---
value: false
status: lean
lean: TopologyByExample.ColumnRefinementExamples.not_countablyTight_cantorColumn
---
## Proof

Let $x$ be a point in the range of $d$. We show that $x$ lies in the closure of $C \setminus \{x\}$, but not in the closure of any countable subset of it. Let $V \ni x$ be open in the refined topology. By the [spreading of open sets](results/open-sets-spread.md) there is an open subset $U \ni x$ of the Cantor set such that $V$ meets $W \setminus E$ for every open $W$ meeting $U$ and every small $E$. Taking $W = U$ and $E = \{x\}$ gives a point of $V$ other than $x$. So $x$ lies in the closure of $C \setminus \{x\}$. If $A \subseteq C \setminus \{x\}$ is countable, then $A$ is small, and [small sets are closed and discrete](results/small-sets-closed-discrete.md). So $x \notin A = \overline{A}$. $\blacksquare$
