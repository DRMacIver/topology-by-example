---
value: false
status: lean
lean: TopologyByExample.SemilatticeSeedCompletions.rationalSequence_not_finiteDimensionalSpace
---
Fix $n \in \mathbb{N}$. There are at most $\mathfrak{c}$ tuples $(A_0, \dots, A_{n+1})$ of subsets of $\mathbb{Q}$ with empty intersection, and there are $\mathfrak{c}$ irrational numbers, so we may injectively assign a distinct irrational $x_A$ to each such tuple $A$. For each $x_A$, its designated rational sequence cannot eventually lie in every $A_i$, so pick an index $\operatorname{idx}(x_A) < n + 2$ for which the sequence is not eventually in $A_{\operatorname{idx}(x_A)}$. Setting $U_i = \mathbb{Q} \cup \{x \in \mathbb{R} \setminus \mathbb{Q} : \operatorname{idx}(x) = i\}$ yields an $(n + 2)$-element open cover. If $\{V_i\}$ were an open shrinking of order at most $n + 1$, then $A = (V_0 \cap \mathbb{Q}, \dots, V_{n+1} \cap \mathbb{Q})$ would have empty intersection; however $x_A$ belongs only to $U_{\operatorname{idx}(x_A)}$, forcing $x_A \in V_{\operatorname{idx}(x_A)}$ and hence forcing the rational sequence of $x_A$ to lie eventually in $V_{\operatorname{idx}(x_A)} \cap \mathbb{Q}$, a contradiction. $\blacksquare$
