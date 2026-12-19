---
name: Doubling along an open set preserves countable tightness
kind: general
concerns: {properties: [countable-tightness]}
status: lean
lean: TopologyByExample.EvaluationGlue.tight
---
## Statement

If $Y$ has [countable tightness](../properties/countable-tightness.md)
and $S\subseteq Y$ is open, then identifying the two copies of each
point of $S$ in $Y\sqcup Y$ gives a space of countable tightness.

## Proof

Both inclusions of $Y$ into the quotient are open. Indeed, the image
of an open set $U$ under one inclusion has inverse images $U$ and
$U\cap S$ under the two inclusions.

Given $x\in\overline A$ in the quotient, write $x=i(y)$ for one
of the inclusions $i$. Since $i$ is open, every open neighbourhood
of $y$ meets $i^{-1}(A)$. Take a countable $C\subseteq i^{-1}(A)$
with $y\in\overline C$. By continuity $x\in\overline{i(C)}$, and
$i(C)$ is a countable subset of $A$. $\blacksquare$
