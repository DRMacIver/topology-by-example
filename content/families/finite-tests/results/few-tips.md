---
name: 'Separating countably many tips'
order: 6
when: [few-tips]
status: lean
lean: TopologyByExample.FiniteTests.Data.separates_of_countable
---
## Statement

If $Y$ is countable, one assignment separates all distinct tips.

## Proof

Number the tips by distinct natural numbers and choose a finite
identifying set at each tip. At $y$ use the union of the identifying
sets for $y$ and its finitely many predecessors. For $y$ earlier
than $z$ both test sets contain the identifying set of $y$. $\blacksquare$
