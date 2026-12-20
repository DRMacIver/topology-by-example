---
name: An obstruction to Lindelöfness in Toronto spaces with isolated points
kind: general
concerns: {properties: [toronto, has-isolated-point, lindelof]}
status: lean
lean: TopologyByExample.TorontoCovers.not_lindelof
---
## Statement

If the cardinality of a [Toronto space](../properties/toronto.md) $X$
has uncountable cofinality and $X$ has an
[isolated point](../properties/has-isolated-point.md), then $X$ is
not [Lindelöf](../properties/lindelof.md).

## Proof

There is an [open cover](toronto-isolated-cover-bound.md) for which each
subcover has cardinality at least $\operatorname{cf}(|X|)$. By hypothesis
this rules out a countable subcover. $\blacksquare$
