---
name: First countability of a quotient cone
kind: general
concerns:
  properties: [first-countable, countably-compact]
  operators: [pathless-circle-cone]
status: lean
lean: TopologyByExample.Alpha.QuotientCone.first_countable_iff
---
## Statement

Let $Y$ be a nontrivial [connected](../properties/connected.md)
[first countable](../properties/first-countable.md) [$T_1$](../properties/t1.md)
space and fix $t\in Y$. Write $C$ for the quotient of $X\times Y$
obtained by collapsing $X\times\{t\}$ to a point.
Then $C$ is first countable if and only if $X$ is first countable
and [countably compact](../properties/countably-compact.md).

## Proof

First countability of $C$ passes to a copy of $X$ at a height other
than $t$. It [implies $\alpha_1$](first-countable-implies-alpha-1.md)
and therefore
[forces countable compactness of $X$](quotient-cone-alpha-properties.md).

Conversely, first countability of both factors gives a countable local
base at every point of the open cylinder $X\times(Y\setminus\{t\})$.
If $X$ is nonempty, countable compactness of $X$ gives a
[countable neighbourhood base at the remaining point](countable-character-collapsed-fibre.md)
using the height map. $\blacksquare$
