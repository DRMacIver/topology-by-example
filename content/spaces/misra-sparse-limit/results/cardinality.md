---
name: Cardinality
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.cardinality
---
## Statement

The sparse Misra limit $X_\omega$ has cardinality $\aleph_1$.

## Proof

We show by induction on $n \in \mathbb{N}$ that $|X_n| = \aleph_1$ and that $X_n$ has at most $\aleph_1$ designated copies of $E_0$. For $n = 0$, [$|X_0| = |E_0| = \aleph_1$](../../misra-e0/results/cardinality.md) and there is $1$ designated copy. Assume the claim holds for $n$. Each designated copy has $1 + 2 \cdot \aleph_1 = \aleph_1$ strands, and each strand yields $2 \cdot \aleph_1 = \aleph_1$ attachment pairs, so at most $\aleph_1 \cdot \aleph_1 \cdot \aleph_1 = \aleph_1$ fresh copies of $E_0$ are attached to form $X_{n+1}$. Thus $X_{n+1}$ has at most $\aleph_1$ designated copies and
$$|X_{n+1}| \le \aleph_1 + \aleph_1 \cdot \aleph_1 = \aleph_1;$$
conversely, $i_n : X_n \to X_{n+1}$ is injective (since $j_n = j_{n+1} \circ i_n$ is an [embedding](closed-stages.md)), giving $|X_{n+1}| \ge \aleph_1$.

Since $X_\omega$ is a quotient of $\bigsqcup_{n \in \mathbb{N}} X_n$, we have $|X_\omega| \le \aleph_0 \cdot \aleph_1 = \aleph_1$. On the other hand, $j_0 : X_0 \to X_\omega$ is injective by the [closed embedding of $X_0$](closed-stages.md), so $|X_\omega| \ge \aleph_1$. Hence $|X_\omega| = \aleph_1$. $\blacksquare$
