---
name: Countable-apex fan tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CountableFanTree.Tree
  module: TopologyByExample.Theorems.SmallFanTree
forms:
  subject: the countable-apex fan tree
---
## Definition

Perform the [small fan test tree construction](../small-fan-test-tree/index.md)
with $I=\mathbb N$ and a fixed free ultrafilter $\mathcal F$ on $I$.
Thus the coordinates are indexed by $J=\mathcal P(\mathbb N)$.
Use the same measurable support condition, with the centre given by
$\mathcal F$ and the marks by evaluation at natural numbers.
Use the empty token and one token $\{\{\{r\}\}\}$ for each real number $r$.

## Description

The [apexes disperse the tree](has-countable-dispersion-set.md).
Even so, [no single point does](has-dispersion-point.md).
The multiplicity of the fans supplies an [uncountable closed discrete
set](lindelof.md) away from the apexes.
