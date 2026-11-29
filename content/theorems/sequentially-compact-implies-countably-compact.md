---
name: Sequentially compact spaces are countably compact
kind: implication
hypotheses: [sequentially-compact]
conclusion: countably-compact
status: lean
lean: instance
cross_ids:
  pi-base: [T000003]
---
## Statement

Every [sequentially compact](../properties/sequentially-compact.md) space is
[countably compact](../properties/countably-compact.md).

## Proof

We use the characterisation of
[countable compactness](../properties/countably-compact.md) by cluster points of
sequences. Let $(x_n)$ be a sequence in a sequentially compact space. Some
subsequence $x_{n_k}$ converges to a point $y$. Every neighbourhood of $y$
contains $x_{n_k}$ for all large $k$, hence contains $x_n$ for infinitely many
$n$. So $y$ is a cluster point of $(x_n)$. $\blacksquare$
