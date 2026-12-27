---
name: 'Countable products of totally countably compact spaces'
kind: general
concerns:
  properties: [totally-countably-compact]
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.pi
---
## Statement

If every $X_i$ for $i\in\mathbb N$ is [totally countably compact](../properties/totally-countably-compact.md),
then so is $\prod_{i\in\mathbb N}X_i$.

## Proof

Given a sequence $(x_n)$ in the product, put $S_0=\mathbb N$.
Starting from an infinite $S_i$, choose a compact $K_i\subseteq X_i$
so that $S_{i+1}=\{n\in S_i:x_n(i)\in K_i\}$ is infinite. This is
possible by applying the hypothesis to coordinate $i$ along $S_i$.

Choose $n_j\in S_{j+1}$ in increasing order. For each $i$, all $x_{n_j}(i)$
with $j\ge i$ belong to $K_i$. Adjoin the finitely many earlier values
to $K_i$ and take the product of the enlarged compact sets. It is compact
and contains the chosen subsequence. $\blacksquare$
