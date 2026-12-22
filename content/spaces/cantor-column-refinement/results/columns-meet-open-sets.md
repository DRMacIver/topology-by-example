---
name: Columns meet open sets outside small sets
status: lean
lean: TopologyByExample.ColumnRefinementExamples.exists_mem_column
order: 2
---
## Statement

Let $U$ be a nonempty open subset of the Cantor set, let $E$ be small and let $b \in C$. Then $U \setminus E$ meets the column at $b$.

## Proof

Let $N$ be such that $\{t : e(j, b, t) \in E\}$ is countable for all $j \ge N$. By the choice of $e$ there is $j \ge N$ with $e(j, b, t) \in U$ for all $t \in C$. Since $C$ is uncountable, some $t$ satisfies $e(j, b, t) \notin E$. $\blacksquare$
