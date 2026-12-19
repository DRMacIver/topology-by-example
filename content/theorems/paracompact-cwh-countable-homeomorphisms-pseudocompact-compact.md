---
name: Pseudocompactness and finite exceptions to separation in paracompact spaces
kind: implication
hypotheses: [paracompact, collectionwise-hausdorff, countable-homeomorphism-group, pseudocompact]
conclusion: compact
status: lean
lean: TopologyByExample.ExceptionalClosedPoints.compact_of_paracompact_pseudocompact
---
## Statement

A [paracompact](../properties/paracompact.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[pseudocompact](../properties/pseudocompact.md) space with
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [compact](../properties/compact.md).

## Proof

Only finitely many points can have a distinct topologically
indistinguishable partner. Otherwise one can choose infinitely many
disjoint pairs of indistinguishable points, either within one infinite
class or in distinct classes. Swapping the members of an arbitrary
selection of these pairs gives uncountably many homeomorphisms.

Let $(U_i)$ be a countable open cover and put $V_n=\bigcup_{i<n}U_i$.
Take a locally finite open refinement. For each of its members choose
an index $i$ such that it lies in $U_i$. Let $F_n$ be the complement
of the union of the members assigned indices at least $n$. Then
$F_n$ is closed, $F_n\subseteq V_n$, and the interiors of the $F_n$
increase to cover $X$ by local finiteness.

Choose $N$ so that $\operatorname{int} F_N$ contains all the exceptional
points. The closed subspace $Y=X\setminus\operatorname{int} F_N$
is $T_0$, paracompact and collectionwise Hausdorff, hence
[normal](paracompact-collectionwise-hausdorff-t0-implies-normal.md).
By Urysohn's lemma on $Y$, take a continuous $[0,1]$-valued function
equal to one on $Y\cap F_{n+N}$ and zero on $Y\setminus V_{n+N}$.
Extend it by one over $F_N$. The definitions agree on the intersection
of the closed pieces. The resulting functions $f_n$ are eventually
identically one on a neighbourhood of each point.

Thus $\sum_n n(1-f_n)$ is locally a finite sum of continuous functions.
By pseudocompactness it has an upper bound $M$. For $n>M$ the set
$V_{n+N}$ must equal $X$, since outside it the $n$th summand alone
is $n$. This proves countable compactness. A locally finite open
refinement in a countably compact space has only finitely many nonempty
members, so paracompactness gives compactness. $\blacksquare$
