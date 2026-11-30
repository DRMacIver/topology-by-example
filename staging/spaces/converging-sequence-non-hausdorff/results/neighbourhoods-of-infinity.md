---
name: The copies of $Y$ converge to $\infty$
status: lean
lean: TopologyByExample.ConvergingSequenceNonHausdorff.hasBasis_nhds_infty
order: 1
---
## Statement

The sets $T_n = \{\infty\} \cup \bigcup_{k \ge n} Y \times \{k\}$, $n \in \mathbb{N}$, form a
neighbourhood base at $\infty$.

## Proof

*Each $T_n$ is a neighbourhood of $\infty$.* Its trace $\bigcup_{k \ge n} Y \times \{k\}$ on
$Y \times \mathbb{N}$ is open, and its complement there is $Y \times \{0, \dots, n - 1\}$, a finite
union of copies of the compact space $Y$, hence compact. So $T_n$ is open.

*Every neighbourhood of $\infty$ contains some $T_n$.* Let $W$ be an open set containing $\infty$.
Then $K = (Y \times \mathbb{N}) \setminus W$ is compact. Its image under the continuous projection
to the discrete space $\mathbb{N}$ is compact, hence finite, so it lies in $\{0, \dots, n - 1\}$ for
some $n$. Then $K \subseteq Y \times \{0, \dots, n - 1\}$, so $T_n \subseteq W$. $\blacksquare$
