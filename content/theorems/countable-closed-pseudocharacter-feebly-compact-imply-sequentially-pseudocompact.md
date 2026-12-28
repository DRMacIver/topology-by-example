---
name: Sequential pseudocompactness from countable closed pseudocharacter
kind: implication
hypotheses: [countable-closed-pseudocharacter, feebly-compact]
conclusion: sequentially-pseudocompact
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.sequential
---
## Statement

Every [feebly compact](../properties/feebly-compact.md) space of
[countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
is [sequentially pseudocompact](../properties/sequentially-pseudocompact.md).

## Proof

Let $(U_n)$ be a sequence of nonempty open sets. Take a point $x$
each of whose neighbourhoods meets infinitely many terms. Choose
decreasing open neighbourhoods $B_k$ of $x$ whose closures intersect
in $\{x\}$. Recursively choose increasing indices $n_k$ for which
$V_k=B_k\cap U_{n_k}$ is nonempty.

Suppose some neighbourhood of $x$ misses infinitely many $U_{n_k}$.
The corresponding subsequence of $(V_k)$ has a cluster point $y$ by
feeble compactness. For each $j$, all but finitely many terms lie in
$B_j$, so $y\in\overline{B_j}$. Thus $y=x$, contradicting the choice
of the subsequence. $\blacksquare$
