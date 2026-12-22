---
value: false
status: lean
lean: TopologyByExample.ColumnRefinementExamples.not_weightAtMostContinuum_cantorColumn
---
## Proof

Suppose that the refined topology has a base $\mathcal{B}$ of cardinality at most $\mathfrak{c}$. Let $x$ be a point in the range of $d$ and let $\mathcal{B}_x = \{B \in \mathcal{B} : x \in B\}$. Since $|\mathcal{B}_x| \le \mathfrak{c} = |C|$, there is an injection $\beta : \mathcal{B}_x \to C$.

Let $B \in \mathcal{B}_x$. Since $x$ lies in no column, $B$ contains $U \setminus E$ for some open subset $U \ni x$ of the Cantor set and some small set $E$. The set $U \setminus E$ [meets every column](results/columns-meet-open-sets.md), so we may choose $y_B \in B$ in the column at $\beta(B)$. Let $A = \{y_B : B \in \mathcal{B}_x\}$. This set misses the range of $d$ and has at most one point in each column, since $\beta$ is injective. So $A$ is small, and [small sets are closed and discrete](results/small-sets-closed-discrete.md). Hence $C \setminus A$ is an open neighbourhood of $x$, and it contains some $B \in \mathcal{B}_x$. But $y_B \in B \cap A$, a contradiction. $\blacksquare$
