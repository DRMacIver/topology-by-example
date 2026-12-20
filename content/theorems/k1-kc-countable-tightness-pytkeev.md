---
name: The Pytkeev property in compactly coherent KC spaces
kind: implication
hypotheses: [k1-space, kc-space, countable-tightness]
conclusion: pytkeev
status: lean
lean: TopologyByExample.PytkeevSpace.of_compactlyCoherent
---
## Statement

Every [compactly coherent](../properties/k1-space.md)
[KC](../properties/kc-space.md) space of
[countable tightness](../properties/countable-tightness.md) has the
[Pytkeev property](../properties/pytkeev.md).

## Proof

Let $x\in\overline S\setminus S$ with $S$ countable, and let $U$ be an
open neighbourhood of $x$. Since $E=(X\setminus U)\cup S$ is not closed,
some compact $K$ meets $E$ in a set that is not closed in $K$.
By the KC property $K\cap E$ is not compact.

Choose a cover of $K\cap E$ by open sets of $X$ with no finite subcover.
Finitely many members cover $K\setminus U$. Removing their union from
$K$ leaves a compact set $L\subseteq U$ meeting $S$ infinitely often,
since otherwise finitely many more members would suffice. Taking
$V_m=L$ for every $m$ gives the [way-below criterion](compact-pytkeev-way-below.md).
$\blacksquare$
