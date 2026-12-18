---
name: P-spaces without injective convergent sequences are anticompact
kind: implication
hypotheses: [p-space, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
status: lean
lean: TopologyByExample.PSpace.anticompact_of_noSequence
---
## Statement

Every [P-space](../properties/p-space.md) with
[no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

Suppose that a compact subset $K$ contains distinct points $x_n$ for
$n\in\mathbb N$. No point belongs to infinitely many of the closures
$\overline{\{x_n\}}$, for the subsequence with these indices would
converge to that point. Hence the open sets
$$
U_n=\bigcap_{k\ge n}\left(X\setminus\overline{\{x_k\}}\right)
$$
cover $X$, where openness follows from the P-space hypothesis. They
increase with $n$, so one $U_n$ must contain $K$. But $x_n\notin U_n$.
$\blacksquare$
