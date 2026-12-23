---
name: The levels are uncountable
status: lean
lean: TopologyByExample.BrianStack.not_countable_level
---
## Statement

Every level $X_n$ is uncountable.

## Proof

Suppose that $X_n$ is countable. Then it is contained in an open set $W\subseteq\mathbb R$ of Lebesgue measure less than $1$. The complement of $W$ is closed and has infinite measure, so it is uncountable. So it meets $X_n$, since $X_n$ is a Bernstein set. This is a contradiction. $\blacksquare$
