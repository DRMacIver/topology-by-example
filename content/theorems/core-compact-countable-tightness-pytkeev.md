---
name: The Pytkeev property in core-compact T₁ spaces
kind: implication
hypotheses: [core-compact, t1, countable-tightness]
conclusion: pytkeev
status: lean
lean: TopologyByExample.PytkeevSpace.of_coreCompact
---
## Statement

Every [core-compact](../properties/core-compact.md)
[T₁](../properties/t1.md) space of
[countable tightness](../properties/countable-tightness.md) has the
[Pytkeev property](../properties/pytkeev.md).

## Proof

Let $x\in\overline S\setminus S$ for a countable set $S$, and let $U$
be an open neighbourhood of $x$. By core compactness choose open
neighbourhoods $V_m$ of $x$ successively, each way below the preceding
one, starting with $V_0$ way below $U$. Each $S\cap V_m$ has $x$ in
its closure and is therefore infinite, since finite sets are closed.
Apply the [way-below criterion](compact-pytkeev-way-below.md).
$\blacksquare$
