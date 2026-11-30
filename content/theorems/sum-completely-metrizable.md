---
name: A disjoint sum is completely metrizable iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: completely-metrizable
status: lean
lean: TopologyByExample.isCompletelyMetrizableSpace_sum_iff
---
## Statement

$X \sqcup Y$ is [completely metrizable](../properties/completely-metrizable.md) if and only if $X$ and $Y$ are both completely metrizable.

## Proof

*If $X$ and $Y$ are completely metrizable.* Let $d_X$ and $d_Y$ be complete metrics inducing the topologies of $X$ and $Y$. For a metric $\rho$, the metric $\min(\rho, 1)$ has the same balls of radius at most $1$, so it has the same Cauchy sequences, the same convergent sequences and the same topology as $\rho$. So we may assume that $d_X$ and $d_Y$ are bounded by $1$. Let $d$ be $d_X$ on $X$, $d_Y$ on $Y$, and $2$ between a point of $X$ and a point of $Y$. The proof that [a disjoint sum is metrizable iff both summands are](sum-metrizable.md) shows that $d$ is a metric inducing the topology of $X \sqcup Y$.

It is complete. Let $(z_k)$ be a Cauchy sequence for $d$. There is $K$ with $d(z_k, z_l) < 1$ for all $k, l \ge K$, so the terms $z_k$ with $k \ge K$ all lie in one summand, say $X$, and form a Cauchy sequence for $d_X$. They converge in $X$ to some point $x$, and since $d = d_X$ on $X$, the sequence $(z_k)$ converges to $x$ for $d$.

*If $X \sqcup Y$ is completely metrizable.* Let $d$ be a complete metric inducing the topology of $X \sqcup Y$. Its restriction to $X$ induces the subspace topology, which is the topology of $X$. It is complete: a Cauchy sequence in $X$ converges in $X \sqcup Y$, and its limit lies in $X$, since $X$ is closed in $X \sqcup Y$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
