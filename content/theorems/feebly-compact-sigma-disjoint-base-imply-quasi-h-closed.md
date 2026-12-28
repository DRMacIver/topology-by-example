---
name: Feebly compact spaces with a σ-disjoint base are quasi-H-closed
kind: implication
hypotheses: [feebly-compact, sigma-disjoint-base]
conclusion: quasi-h-closed
status: lean
lean: TopologyByExample.FeeblyCompactSpace.quasiHClosed_of_sigmaDisjointBase
---
## Statement

Every [feebly compact](../properties/feebly-compact.md) space
with a [σ-disjoint base](../properties/sigma-disjoint-base.md)
is [quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

Given an open cover, keep the basic open sets contained in at
least one member of the cover. These form an open cover in
countably many pairwise disjoint families. Hence
[finitely many of their closures cover](feebly-compact-sigma-disjoint-cover.md).
Enlarge each of the selected basic sets to a member of the given
cover. Their closures still cover. $\blacksquare$
