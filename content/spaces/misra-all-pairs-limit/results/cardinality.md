---
name: Cardinality
status: lean
lean: TopologyByExample.MisraAllPairs.cardinality_limit
---
## Statement

The all-pairs Misra limit $X_\omega$ has cardinality $\aleph_1$.

## Proof

We show by induction that $|X_n| = \aleph_1$ for every $n \in \mathbb{N}$. For $n = 0$, [$|X_0| = |E_0| = \aleph_1$](../../misra-e0/results/cardinality.md). If $|X_n| = \aleph_1$, then $X_{n+1}$ is a quotient of $X_n \sqcup (X_n^2 \times E_0)$, so
$$|X_{n+1}| \le \aleph_1 + \aleph_1^2 \cdot \aleph_1 = \aleph_1;$$
conversely, $i_n : X_n \to X_{n+1}$ is injective (since $j_n = j_{n+1} \circ i_n$ is an [embedding](closed-stages.md)), giving $|X_{n+1}| \ge \aleph_1$.

Since $X_\omega$ is a quotient of $\bigsqcup_{n \in \mathbb{N}} X_n$, we have $|X_\omega| \le \aleph_0 \cdot \aleph_1 = \aleph_1$. On the other hand, $j_0 : X_0 \to X_\omega$ is injective by the [closed embedding of $X_0$](closed-stages.md), so $|X_\omega| \ge \aleph_1$. Hence $|X_\omega| = \aleph_1$. $\blacksquare$
