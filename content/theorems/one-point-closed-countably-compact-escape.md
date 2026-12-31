---
name: 'Selecting a sequence at infinity using closed countably compact subsets'
kind: general
concerns:
  properties: [countably-compact, compact, countably-paracompact, normal, r0, frechet-urysohn]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.escape_onePoint
---
## Statement

Let $X$ be either [countably paracompact](../properties/countably-paracompact.md)
or both [normal](../properties/normal.md) and [$R_0$](../properties/r0.md).
Suppose every closed [countably compact](../properties/countably-compact.md)
subset of $X$ is [compact](../properties/compact.md).
If $A$ is a subset of the
[one-point compactification](../operators/one-point-compactification.md)
$X^*$ and $\infty\in\overline A$, then there is a sequence in $A$
converging to $\infty$.

## Proof

If $\infty\in A$, take the constant sequence. Otherwise the closure
$F$ of $A$ in $X$ is noncompact, since a closed compact set is
closed in $X^*$. By hypothesis $F$ is not countably compact.

*Countable paracompactness.* Take a countable open cover of $F$ with
no finite subcover, and let $F_n$ consist of the points of $F$ missed
by its first $n$ members. These are nonempty closed sets decreasing
to the empty set. By [countable paracompactness](countably-paracompact-decreasing-closed-sets.md)
there are decreasing open $G_n\supseteq F_n$ with
$\bigcap_n\overline{G_n}=\varnothing$.

*Normality and $R_0$.* The closed subspace $F$ is normal and $R_0$.
Hence it [fails pseudocompactness](normal-pseudocompact-r0-implies-countably-compact.md).
By the Tietze extension theorem an unbounded continuous real function
on $F$ extends to a continuous $f:X\to\mathbb R$. The decreasing open
sets $G_n=\{x:|f(x)|>n\}$ meet $F$, and again the intersection of
their closures is empty.

In both cases choose $a_n\in G_n\cap A$, possible by density in $F$.
Every compact subset of $X$ lies in the complement of some
$\overline{G_n}$ by compactness, so $a_n\to\infty$. $\blacksquare$
