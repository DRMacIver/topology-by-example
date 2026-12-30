---
name: Regular feebly compact locally Lindelöf spaces are weakly locally compact
kind: implication
hypotheses: [regular, locally-lindelof, feebly-compact]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.FeeblyCompactSpace.weakly_locally_compact
---
## Statement

Every [regular](../properties/regular.md),
[locally Lindelöf](../properties/locally-lindelof.md),
[feebly compact](../properties/feebly-compact.md) space is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Given a Lindelöf neighbourhood of $x$, choose an open neighbourhood
$U$ of $x$ whose closure lies inside it. The closure is Lindelöf as
a closed subspace of the original neighbourhood. It is also
[feebly compact](feebly-compact-regular-closed.md) since it is the
closure of an open set. Hence it is
[quasi-H-closed](lindelof-feebly-compact-implies-quasi-h-closed.md),
and [regularity makes it compact](regular-quasi-h-closed-implies-compact.md). $\blacksquare$

The argument shows that in a regular feebly compact space every
Lindelöf neighbourhood of a point contains a compact one.
