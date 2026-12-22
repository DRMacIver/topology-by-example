---
name: A homotopy unit from a pointed contraction of a clopen subspace
kind: general
concerns:
  properties: [pointed-contractions, h-space]
status: lean
lean: TopologyByExample.PointedContractions.admitsHSpace_of_clopen
---
## Statement

Let $S$ be a clopen subspace of $X$ and $e \in S$. If $S$ admits a
[pointed contraction](../properties/pointed-contractions.md) at $e$,
then $X$ admits an [H-space structure](../properties/h-space.md).

## Proof

Define a continuous multiplication on the two complementary clopen
parts of $X \times X$ by
$$
\mu(x,y)=
\begin{cases}
y & x \in S,\\
x & x \notin S.
\end{cases}
$$
Left translation by $e$ is the identity, so in particular $\mu(e,e)=e$.
Right translation by $e$ collapses $S$ to $e$ and fixes its complement.
Reverse the given pointed contraction on $S$ and keep the complement
fixed. The two homotopies fit together continuously since $S$ is clopen.
This gives a homotopy from right translation to the identity fixing $e$.
$\blacksquare$
