---
name: Uncountable rows with a distinguished bottom row
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FortRows.Space
  module: TopologyByExample.Spaces.RealAndMetric.Bundle11
forms:
  subject: the space of uncountable rows with a distinguished bottom row
---
## Definition

Take rows $R_n=\{n\}\times\mathbb R$ for $n\in\mathbb N$ and add one point
$p$. All points in the rows are isolated. A set $U$ containing $p$ is open
if there is an $N$ such that $R_n\setminus U$ is countable for $n=0$ and
for every $n>N$.

This condition is preserved by enlargement. For the intersection of two
neighbourhoods of $p$, take the larger threshold and use the fact that
two countable sets have countable union.

## Description

Every [countable set is closed](countable-sets-closed.md), and
$p$ is the [only non-isolated point](almost-discrete.md).
The union of the positive rows is a
[cozero set without a cozero complement](cozero-complemented.md).
