---
name: 'Preserving the $\alpha$-properties when sets converging to infinity meet compact sets finitely'
kind: general
concerns:
  properties: [compact, hemicompact, strategically-k-menger, k1-space, pseudoradial, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.OnePointTests.alpha_of_compact_finite
---
## Statement

Write $X^*$ for the [one-point compactification](../operators/one-point-compactification.md)
of $X$. Call a subset of $X^*$ *compact-finite in $X$* if it meets
every [compact](../properties/compact.md) subset of $X$ in finitely many
points. Suppose each countably infinite set converging to $\infty$
is compact-finite in $X$, and assume one of the following.

* $X$ is [hemicompact](../properties/hemicompact.md).
* $X$ is a [$k_1$-space](../properties/k1-space.md) or
  [pseudoradial](../properties/pseudoradial.md), and admits [eventual finite selections from $k$-covers](one-point-alpha-open-game-test.md).
  That is, from each sequence of $k$-covers $\mathcal U_n$ one can choose finite
  $\mathcal V_n\subseteq\mathcal U_n$ so that every compact set lies in one
  member of $\mathcal V_n$ for all sufficiently large $n$.

Then each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
passes from $X$ to $X^*$.

## Proof

Ordinary points use the open copy of $X$. In the hemicompact case take
an increasing sequence of compact sets $K_n$ cofinal among all compact
subsets. For countably infinite sets $S_n$ converging to $\infty$ take
$\bigcup_n(S_n\setminus K_n)$. This contains almost all of every $S_n$,
and each compact set meets only finitely many terms, each finitely.
Thus the union converges to $\infty$.

For the second case fix a countably infinite set $S$ converging to $\infty$ and a compact $K\subseteq X$.
The saturation $K^\uparrow$ of $K$ is compact, since any finite family
of open sets covering $K$ covers the saturation too. Put
$$B=(S\cap X)\setminus K^\uparrow,\qquad
F=\bigcup_{b\in B}\overline{\{b\}}^{\,X}.$$
Then $F$ misses $K$, since $x\in K\cap\overline{\{b\}}$ would put $b$
in every open superset of $K$. The same argument for any compact
$L\subseteq X$ shows that $F\cap L$ is the trace on $L$ of the union
of point closures for $b\in B\cap L^\uparrow$. Only finitely many
closures occur by compact-finiteness, so $F\cap L$ is closed in $L$.

For a $k_1$-space this gives closedness of $F$. It also implies
sequential closedness, since a convergent sequence with its limit
is compact. In the pseudoradial case this suffices here because $F$
is a countable union of closed sets. Indeed, a well-ordered net in $F$
converging outside $F$ must eventually miss each of those closed sets.
The countably many resulting tail indices are cofinal, so a cofinal
sequence gives a contradiction to sequential closedness.

Thus $X\setminus F$ is an open neighbourhood of $K$ meeting $S$ only
in the finite set $S\cap K^\uparrow$. Apply the
[open neighbourhood test](one-point-alpha-open-game-test.md). $\blacksquare$

[Strategically $k$-Menger](../properties/strategically-k-menger.md) spaces
[admit eventual finite selections from $k$-covers](eventual-compact-selections.md).
