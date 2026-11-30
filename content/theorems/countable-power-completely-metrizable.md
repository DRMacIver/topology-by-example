---
name: A countable power is completely metrizable iff the space is
kind: transfer
operator: countable-power
rule: iff-all
property: completely-metrizable
status: lean
lean: TopologyByExample.isCompletelyMetrizableSpace_pi_nat_iff
---
## Statement

$X^{\mathbb{N}}$ is [completely metrizable](../properties/completely-metrizable.md) if and only if $X$ is completely metrizable.

## Proof

*If $X$ is completely metrizable.* Let $d$ be a complete metric inducing the topology of $X$, let $\rho = \min(d, 1)$, and let
$$D(x, y) = \sum_{n \in \mathbb{N}} 2^{-n} \rho(x_n, y_n)$$
for $x, y \in X^{\mathbb{N}}$. The proof that [a countable power is metrizable iff the space is](countable-power-metrizable.md) shows that $\rho$ is a metric inducing the topology of $X$ and that $D$ is a metric inducing the product topology. The metric $\rho$ is complete, since it has the same balls of radius at most $1$ as $d$, and so the same Cauchy sequences and the same convergent sequences.

We show that $D$ is complete. Let $(x^k)_k$ be a Cauchy sequence for $D$. For each $n$, $\rho(x^k_n, x^l_n) \le 2^n D(x^k, x^l)$, so $(x^k_n)_k$ is Cauchy for $\rho$ and converges in $X$ to some $z_n$. Then $x^k \to z = (z_n)$ in the product topology, since every basic open set containing $z$ restricts only finitely many coordinates, and so $x^k \to z$ for $D$.

*If $X^{\mathbb{N}}$ is completely metrizable.* Let $D$ be a complete metric inducing the topology of $X^{\mathbb{N}}$. Then $X$ is metrizable, by the theorem that [a countable power is metrizable iff the space is](countable-power-metrizable.md), and so Hausdorff, since [metrizable spaces are Hausdorff](metrizable-implies-t2.md).

Let $C \subseteq X^{\mathbb{N}}$ be the set of constant sequences. It is closed: if $x \notin C$, then $x_n \ne x_0$ for some $n$; choose disjoint open sets $U \ni x_n$ and $V \ni x_0$ of $X$; the sequences $y$ with $y_n \in U$ and $y_0 \in V$ form an open set containing $x$ and no constant sequence.

The map $\delta : X \to C$ sending a point to the constant sequence is a homeomorphism, by the theorem that [a space embeds in its countable power as the constant sequences](countable-power-diagonal-embedding.md). So $D'(a, b) = D(\delta(a), \delta(b))$ is a metric inducing the topology of $X$, and it is complete: if $(a_k)$ is Cauchy for $D'$, then $\bigl(\delta(a_k)\bigr)$ is Cauchy for $D$, so it converges in $X^{\mathbb{N}}$, its limit lies in the closed set $C$, so it is $\delta(a)$ for some $a \in X$, and $a_k \to a$. $\blacksquare$
