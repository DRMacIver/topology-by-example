---
name: 'When positive sets contain countable positive subsets'
order: 6
status: lean
lean: TopologyByExample.IdealPoint.System.countable_positive
---
## Statement

Regard $\mathcal I$ as a subspace of $\{0,1\}^D$ by characteristic
functions. If it is Lindelöf, every positive set contains a countable
positive subset, so $Z(\mathcal I)$ has [countable tightness](../../../properties/countable-tightness.md).

## Proof

For positive $A$ the sets $\{S\in\mathcal I:a\notin S\}$, with
$a\in A$, are open and cover $\mathcal I$. Take a countable
subcover. Its labels cannot all belong to any one small set,
so they form a countable positive subset. Now use the
[closure test](closure.md). $\blacksquare$
