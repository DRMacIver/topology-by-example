---
name: "Convergent sequences and the indiscrete double"
kind: transfer
operator: indiscrete-double
rule: iff-all
property: has-nontrivial-convergent-sequence
status: lean
lean: TopologyByExample.IndiscreteFibres.convergent_iff
---
## Statement

A space $X$ has a [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) if and only if its [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ does.

## Proof

An injective sequence $x_n\to x$ gives $(x_n,i)\to(x,i)$. Conversely let $(x_n,i_n)\to(x,i)$ be injective. Each point of $X$ occurs at most $|I|$ times as some $x_n$, so infinitely many different points occur, and a subsequence with distinct $x_n$ converges to $x$. $\blacksquare$
