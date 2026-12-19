---
name: Toronto spaces of cardinality $\aleph_1$ without isolated points are Rothberger
kind: implication
hypotheses: [toronto, cardinality-aleph-one, ~has-isolated-point]
conclusion: rothberger
status: lean
lean: TopologyByExample.TorontoCovers.rothberger
---
## Statement

Every [Toronto space](../properties/toronto.md) of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md) without
[isolated points](../properties/has-isolated-point.md) is
[Rothberger](../properties/rothberger.md).

## Proof

Play the given sequence of open covers against the
[winning strategy for the second player](toronto-aleph-one-no-isolated-strategically-rothberger.md).
Its responses select one set from each cover and together cover the space.
$\blacksquare$
