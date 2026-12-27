---
name: Convergent selections from countably pracompact spaces
kind: implication
hypotheses: [countable-closed-pseudocharacter, countably-pracompact]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.selectivelySequential
---
## Statement

Every [countably pracompact](../properties/countably-pracompact.md)
space of [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Choose a dense set $D$ every sequence in which has a cluster point in
the space. Given nonempty open sets $U_n$, select $u_n\in D\cap U_n$
and take a cluster point $x$ of $(u_n)$. Choose decreasing open
neighbourhoods $B_k$ of $x$ whose closures intersect in $\{x\}$.
There are increasing indices $n_k$ with $u_{n_k}\in B_k$.

If $(u_{n_k})$ failed to converge to $x$, some subsequence would miss
a neighbourhood of $x$. The subsequence still lies in $D$, so has a
cluster point. It is eventually in each $B_k$, so its cluster point
must lie in every $\overline{B_k}$ and therefore equal $x$. This is a
contradiction. $\blacksquare$
