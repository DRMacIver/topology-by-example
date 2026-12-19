---
name: A space with a Menger infinite power is compact
kind: general
status: lean
lean: TopologyByExample.CoverGames.compact_of_infinite_power
concerns:
  properties: [menger, compact]
---
## Statement

If $I$ is infinite and $X^I$ is [Menger](../properties/menger.md),
then $X$ is [compact](../properties/compact.md).

## Proof

Choose distinct $i_n\in I$ for $n\in\mathbb N$. Projection onto these
coordinates maps $X^I$ continuously onto $X^{\mathbb N}$. Given a
sequence of open covers of the latter, pull them back and use the
Menger property of $X^I$. The corresponding finite selections from
the original covers cover $X^{\mathbb N}$ by surjectivity. Thus
$X^{\mathbb N}$ is Menger, so the
[countable power theorem](countable-power-menger-implies-compact.md)
gives compactness.
$\blacksquare$
