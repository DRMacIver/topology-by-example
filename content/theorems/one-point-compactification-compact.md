---
name: A one-point compactification is compact
kind: transfer
operator: one-point-compactification
clauses:
  - [result.compact]
status: lean
lean: instance
---
## Statement

For every space $X$, the one-point compactification $X^*$ is compact.

## Proof

Let $\mathcal{W}$ be an open cover of $X^*$, and choose $W_0 \in \mathcal{W}$
containing $\infty$. Then $K = X \setminus W_0$ is compact in $X$. The traces
$W \cap X$, $W \in \mathcal{W}$, are open in $X$ and cover $K$, so finitely many
of them, from $W_1, \dots, W_k \in \mathcal{W}$, cover $K$. Then
$W_0, W_1, \dots, W_k$ cover $X^*$. $\blacksquare$
