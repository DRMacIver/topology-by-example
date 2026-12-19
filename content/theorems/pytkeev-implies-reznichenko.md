---
name: Pytkeev spaces have the Reznichenko property
kind: implication
hypotheses: [pytkeev]
conclusion: reznichenko
status: lean
lean: TopologyByExample.PytkeevSpace.reznichenko
---
## Statement

The [Pytkeev property](../properties/pytkeev.md) implies the
[Reznichenko property](../properties/reznichenko.md).

## Proof

Take $x\in\overline A\setminus A$. By the Pytkeev property there are
infinite sets $S_i\subseteq A$ such that every neighbourhood of $x$
contains some $S_i$.

For the $n$th block choose one point in each of $S_0,\ldots,S_n$,
avoiding the finitely many points chosen in earlier blocks.
This gives disjoint finite blocks. Any neighbourhood containing
$S_i$ meets the $n$th block whenever $n\ge i$. $\blacksquare$
