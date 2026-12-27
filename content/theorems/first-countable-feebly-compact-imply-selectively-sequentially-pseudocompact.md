---
name: 'Convergent selections in first-countable feebly compact spaces'
kind: implication
hypotheses: [first-countable, feebly-compact]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.SelectivelySequentiallyPseudocompactSpace.of_feeblyCompact
---
## Statement

A [first-countable](../properties/first-countable.md)
[feebly compact](../properties/feebly-compact.md) space is
[selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Given nonempty open sets $U_n$, take $x$ such that every neighbourhood
of $x$ meets infinitely many $U_n$, counting indices. Choose a decreasing
countable neighbourhood base $(B_k)$ at $x$. Recursively choose strictly
increasing indices $n_k$ with $B_k\cap U_{n_k}\ne\varnothing$ and select
$x_{n_k}$ in this intersection. At unused indices choose $x_n\in U_n$
arbitrarily. Then $x_{n_k}\to x$. $\blacksquare$
