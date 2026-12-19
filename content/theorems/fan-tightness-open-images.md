---
name: Open continuous images preserve both forms of countable fan tightness
kind: general
concerns:
  properties: [countable-fan-tightness, countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.FanTightness.of_openMap
---
## Statement

An open continuous surjection preserves
[countable fan tightness](../properties/countable-fan-tightness.md)
and [countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Let $f:X\to Y$ be the surjection. Given $y\in\overline{A_n}$
for all $n$, take $x$ with $f(x)=y$. Every open neighbourhood of $x$
maps to a neighbourhood of $y$, so $x\in\overline{f^{-1}(A_n)}$.
Make the selections in the inverse images and apply $f$.
The images satisfy the required size bound and by continuity the
closure of their union contains $y$. $\blacksquare$
