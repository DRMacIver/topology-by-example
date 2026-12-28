---
name: Weakly σ-discrete spaces of countable extent are Rothberger
kind: implication
hypotheses: [weakly-sigma-discrete, countable-extent]
conclusion: rothberger
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.rothberger
---
## Statement

Every [weakly σ-discrete](../properties/weakly-sigma-discrete.md) space
of [countable extent](../properties/countable-extent.md) is
[Rothberger](../properties/rothberger.md).

## Proof

Let $D_n$ be discrete subspaces covering $X$ such that each
$F_n=\bigcup_{i<n}D_i$ is closed. Given a sequence of open covers,
partition the indices into infinite sets $I_0,I_1,\ldots$.

At stage $n$ let $U$ be the union of all the open sets chosen at
earlier stages. Inductively $U$ contains $F_n$, starting with
$F_0=\varnothing$. Then $F_{n+1}\setminus U$ is closed in $X$ and
contained in the discrete set $D_n$, so it is countable. Assign
each of its points a different index in $I_n$ and choose a member
of that cover containing the point. Make arbitrary choices for the
unused indices of $I_n$. This covers $F_{n+1}$ together with the earlier
choices, so eventually every point is covered. $\blacksquare$
