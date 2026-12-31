---
name: 'The strong Choquet criterion for arbitrary measure refinements'
kind: general
concerns:
  properties: [strongly-choquet, completely-baire]
status: lean
lean: TopologyByExample.MeasureInterval.strong_iff
---
## Statement

Let $X$ be the [measure refinement](measure-traces-closures.md)
of a possibly nonmeasurable set $S$ of finite outer measure.
A subspace $Y\subseteq X$ is
[strongly Choquet](../properties/strongly-choquet.md) if and only
if $Y$ is Lebesgue measurable as a subset of the real line.

## Proof

*From measurability to the game.* Apply the
[compact neighbourhood image theorem](measure-traces-compact-images.md).

*From the game to measurability.* Write $P$ for a measurable hull
of $S$. Use the same point ultrafilters for the measure refinement
$Z$ of $P$. Every $x\in X$ accepts $P$, hence accepts the chosen
hull of $P$ as well. Thus $X\subseteq Z$, and the traces on $X$
are the restrictions of the corresponding traces on $Z$. In
particular $Y$ has the same subspace topology in $Z$ as in $X$.
Apply the [measurability theorem](measure-traces-measurable-subspaces.md)
in $Z$. $\blacksquare$
