---
name: Almost Lindelöf
role: secondary
counted: false
lean: (TopologyByExample.AlmostLindelofSpace X)
lean_invariant: TopologyByExample.AlmostLindelofSpace.invariant
forms:
  adjective: almost Lindelöf
  predicate: is almost Lindelöf
  negation: is not almost Lindelöf
  plural: are almost Lindelöf
  plural_negation: are not almost Lindelöf
---
## Definition

A space $X$ is **almost Lindelöf** if every open cover $\mathcal U$ of $X$ has a countable subfamily
$\mathcal V$ such that $X=\bigcup_{V\in\mathcal V}\overline V$.

## Motivation

The almost Lindelöf property lies between the
[Lindelöf](../theorems/lindelof-implies-almost-lindelof.md)
and [weakly Lindelöf](../theorems/almost-lindelof-implies-weakly-lindelof.md) properties.
It covers $X$ by a countable union of closures. Weak Lindelöfness requires
only the closure of the countable union to cover $X$.
In [regular spaces](../theorems/regular-almost-lindelof-implies-lindelof.md)
the almost Lindelöf and Lindelöf properties coincide.
