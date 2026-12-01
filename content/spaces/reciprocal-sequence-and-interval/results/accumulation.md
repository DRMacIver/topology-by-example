---
name: Infinite accumulation without condensation
status: lean
lean: TopologyByExample.BookIllustrations.reciprocal_accumulation
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 1, p. 60'}
---
## Statement

For $A=\{1/n:n\geq1\}\cup[2,3]$, zero is an accumulation point in
$\mathbb R$. Every neighbourhood of zero meets $A$ in infinitely many points,
but some neighbourhood meets $A$ in only countably many points. Thus zero is
not a condensation point of $A$, where a condensation point is one whose
every neighbourhood meets the set in uncountably many points.

## Proof

The positive reciprocals are distinct and tend to zero, so every neighbourhood
of zero contains all but finitely many of them. On the other hand,
$(-\infty,2)\cap A=\{1/n:n\geq1\}$ is countable. $\blacksquare$
