---
name: Indiscrete spaces are sequentially compact
kind: implication
hypotheses: [indiscrete]
conclusion: sequentially-compact
status: lean
lean: instance
cross_ids:
  pi-base: [T000198, T000251, T000448, T000657, T000806, T000825, T000830]
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

If $X$ is empty, there is no sequence in it. Otherwise let $(x_n)$ be a sequence
in the indiscrete space $X$. The only neighbourhood of $x_0$ is $X$, which
contains every term, so $x_n \to x_0$, and the sequence is a convergent
subsequence of itself. $\blacksquare$
