---
name: 'Finite Markov memory and σ-metacompactness'
kind: general
concerns: {properties: [weakly-locally-compact, t2, metacompact]}
status: lean
lean: TopologyByExample.CompactPoint.markov_iff
references:
  - source: qagt-v34n1-p1-clontz
    locator: 'Theorem 1.5 and Questions 1.6–1.7, pp. 2–3'
    note: 'The theorem records Gruenhage''s one-move characterization. The finite-memory direction answers the Markov part of the questions for Hausdorff spaces.'
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) and suppose each
point has a [compact neighbourhood](../properties/weakly-locally-compact.md).
In the [compact-point game](compact-point-game-blocks.md) on $X$,
K has a winning $k$-Markov strategy for some finite $k$ if and
only if $X$ is **σ-metacompact**, meaning that every open cover
has an open refinement covering $X$ which is a countable union
of point-finite families.

## Proof

*From a winning strategy to σ-metacompactness.* Given an open
cover, use the [trapping condition](compact-point-game-traps.md)
to choose a neighbourhood $V_x$ and an index $a(x)$ at each point,
shrinking $V_x$ to lie inside a cover member. Thus
$x\in R_{a(x)}(y)$ whenever $y\in V_x$.

Well-order $X$ and choose [countable batches](compact-point-game-batches.md)
of centres. Number the centres in each batch injectively by
natural numbers. For each pair $(n,j)$ use the family of all
selected $V_x$ with $a(x)=n$ and number $j$ in their batch.
If $y\in V_x$ for a member of this family then $x\in R_n(y)$.
This compact set [meets only finitely many batches](compact-point-game-compact-finite.md),
and each batch contributes at most one centre of number $j$.
Thus each family is point-finite and the families together cover $X$.

*From σ-metacompactness to a winning strategy.* Cover $X$ by
interiors of compact neighbourhoods. Choose an open refinement
covering $X$ in point-finite families $\mathcal U_i$, and choose
a compact set containing each member of each family. Play the
empty set initially. After $p_n$ play the union of the chosen
compact sets for all members of $\mathcal U_0,\ldots,\mathcal U_n$
containing $p_n$. Only finitely many sets enter this union.
Each $U\in\mathcal U_i$ can be visited at most once from round
$i$ onwards, so this $1$-Markov strategy wins. $\blacksquare$
