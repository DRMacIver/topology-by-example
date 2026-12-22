---
name: A cover dichotomy for completely normal ultraconnected spaces
kind: implication
hypotheses: [completely-normal, ultraconnected, ~lindelof]
conclusion: countably-compact
status: lean
lean: TopologyByExample.UltraconnectedSpace.countablyCompact_of_not_lindelof
---
## Statement

Every [completely normal](../properties/completely-normal.md)
[ultraconnected](../properties/ultraconnected.md) space is
[Lindelöf](../properties/lindelof.md) or
[countably compact](../properties/countably-compact.md).

## Proof

Write $x\le y$ when $y\in\overline{\{x\}}$. Any two points have
a common upper bound by ultraconnectedness. Complete normality
makes any two [upper bounds of the same point comparable](completely-normal-comparable-specialisations.md).

Suppose $X$ is not countably compact and take a countable open
cover $(U_n)$ with no finite subcover. Choose $x_n\notin U_n$
and a common upper bound $y_n$ of $x_0$ and $x_n$.
Then $y_n\notin U_n$ since open sets are lower sets.

For each $t\in X$ take an upper bound $z$ of $x_0$ and $t$.
Choose $n$ with $z\in U_n$. Both $z$ and $y_n$ are above $x_0$,
and $y_n\le z$ would give $y_n\in U_n$. Thus $t\le z\le y_n$.
From any open cover choose one member containing each $y_n$.
These countably many members cover $X$. $\blacksquare$
