---
name: A closed extension reflects limit-point compactness
kind: transfer
operator: closed-extension
clauses:
  - [~result.limit-point-compact, arg1.limit-point-compact]
status: lean
lean: TopologyByExample.ClosedExtension.limitPointCompact_of_closedExtension
---
## Statement

If $X^+$ is [limit-point compact](../properties/limit-point-compact.md), then so is $X$.

## Proof

Write $p$ for the added point of $X^+$, and let $S \subseteq X$ be infinite. Then $S$ is an infinite subset of $X^+$, so it has an accumulation point $z \in X^+$. Because $\{p\}$ is open in $X^+$ and disjoint from $S$, we cannot have $z = p$; thus $z \in X$. For any neighbourhood $U$ of $z$ in $X$, the set $U \cup \{p\}$ is a neighbourhood of $z$ in $X^+$ and therefore meets $S \setminus \{z\}$ in a point of $U \cap (S \setminus \{z\})$. Hence $z$ is an accumulation point of $S$ in $X$. $\blacksquare$
