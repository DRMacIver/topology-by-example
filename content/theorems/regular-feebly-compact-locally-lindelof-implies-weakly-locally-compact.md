---
name: Lindelöf neighbourhoods in regular feebly compact spaces
kind: implication
hypotheses: [regular, feebly-compact, locally-lindelof]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.FeeblyCompactSpace.weakly_locally_compact
---
## Statement

In a [regular](../properties/regular.md),
[feebly compact](../properties/feebly-compact.md) space, every
Lindelöf neighbourhood contains a compact neighbourhood. Thus
[local Lindelöfness](../properties/locally-lindelof.md) implies
[weak local compactness](../properties/weakly-locally-compact.md).

## Proof

Given a Lindelöf neighbourhood of $x$, choose an open neighbourhood
$U$ of $x$ whose closure lies inside it. The closure is Lindelöf as
a closed subspace of the original neighbourhood. It is also feebly
compact since it is the closure of an open set. Hence it is
quasi-H-closed, and [regularity makes it compact](regular-quasi-h-closed-implies-compact.md). $\blacksquare$
