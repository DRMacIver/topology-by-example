---
name: 'Strong monotone monolithicity without meta-Lindelöfness'
kind: general
concerns:
  properties: [meta-lindelof]
status: lean
lean: TopologyByExample.TransversalFans.Data.zfc
references:
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Section 4, Problem 10, p. 11 and Problem 19, p. 15'
    note: 'The construction uses uncountable partial transversals to meet both requirements.'
---
## Statement

On every uncountable alphabet there is a
[full transversal fan](../families/transversal-fans/index.md)
that is [strongly monotonically monolithic](transversal-fan-networks.md),
is not [meta-Lindelöf](../properties/meta-lindelof.md) and has
no point-countable basis. Distinct nodes have at most countably
many common tips, yet every uncountable partial transversal
is captured in an uncountable set.

## Proof

Use the [maximal construction](transversal-fan-maximal.md)
with countable sets as the small sets.
[Pairs are present](transversal-fan-full.md) and
[node intersections are countable](transversal-fan-overlap.md).
The [standard basis](../families/transversal-fans/results/countable-incidence.md)
therefore gives strong monotone monolithicity.

Every uncountable partial transversal is
[captured](transversal-fan-capture.md). Hence no cutoff leaves
[only countably many tips at every node](../families/transversal-fans/results/uncountable-capture.md).
This excludes both
[meta-Lindelöfness](../families/transversal-fans/results/countable-cuts.md)
and a [point-countable basis](../families/transversal-fans/results/point-countable.md). $\blacksquare$
