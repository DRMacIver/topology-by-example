---
name: Toronto spaces of cardinality $\mathfrak c$ with an isolated point are not Lindelöf
kind: implication
hypotheses: [toronto, cardinality-c, has-isolated-point]
conclusion: ~lindelof
status: lean
lean: TopologyByExample.TorontoCovers.not_lindelof_continuum
---
## Statement

A [Toronto space](../properties/toronto.md) of
[cardinality $\mathfrak c$](../properties/cardinality-c.md) with an
[isolated point](../properties/has-isolated-point.md) cannot be
[Lindelöf](../properties/lindelof.md).

## Proof

By König's theorem, $\operatorname{cf}(2^{\aleph_0})>\aleph_0$.
Since $\mathfrak c=2^{\aleph_0}$, the
[cofinality bound for subcovers](toronto-isolated-lindelof-cofinality.md)
gives the conclusion. $\blacksquare$
