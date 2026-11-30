---
name: Completely metrizable spaces are Baire spaces
kind: implication
hypotheses: [completely-metrizable]
conclusion: baire
status: lean
lean: TopologyByExample.baireSpace_of_isCompletelyMetrizableSpace
cross_ids:
  pi-base: [T000133, T000135, T000645]
---
## Statement

Every [completely metrizable](../properties/completely-metrizable.md) space is a
[Baire space](../properties/baire.md): the intersection of a sequence of dense
open sets is dense.

## Proof

This is the Baire category theorem. Let $d$ be a complete metric inducing the
topology of $X$, let $G_0, G_1, \dots$ be dense open sets, and let $V$ be a
nonempty open set. We show that $V$ meets $\bigcap_n G_n$. Write
$\overline{B}(x, r) = \{y : d(x, y) \le r\}$, a closed set.

Choose $x_0 \in V$ and $0 < r_0 < 1$ with $\overline{B}(x_0, r_0) \subseteq V$.
Given $x_n$ and $r_n > 0$, the set $B(x_n, r_n) \cap G_n$ is open, and nonempty
since $G_n$ is dense. Choose a point $x_{n+1}$ of it and
$0 < r_{n+1} < r_n / 2$ with
$\overline{B}(x_{n+1}, r_{n+1}) \subseteq B(x_n, r_n) \cap G_n$. Write
$D_n = \overline{B}(x_n, r_n)$. Then $D_0 \supseteq D_1 \supseteq \cdots$ and
$r_n < 2^{-n}$. For $m \ge n$, $x_m \in D_m \subseteq D_n$, so
$d(x_m, x_n) \le r_n < 2^{-n}$, and $(x_n)$ is a Cauchy sequence. Let $p$ be its
limit. For each $n$ the terms $x_m$ with $m \ge n$ lie in the closed set $D_n$,
so $p \in D_n$. Hence $p \in D_0 \subseteq V$, and $p \in D_{n+1} \subseteq G_n$
for every $n$. $\blacksquare$
