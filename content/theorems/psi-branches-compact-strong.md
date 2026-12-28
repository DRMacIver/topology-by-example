---
name: Strong Fréchet selection for compactified branch spaces
kind: general
concerns: {properties: [strongly-frechet-urysohn, compact, t2]}
status: lean
lean: TopologyByExample.PsiPartitions.branches.compact_strong
---
## Statement

For any family of binary branches, the
[one-point compactification](../operators/one-point-compactification.md)
of its [Ψ-space](../families/psi-spaces/index.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

The Ψ-space is first countable, since at each tip there are only
countably many finite deletions. It is
[locally compact](../families/psi-spaces/values/compact-open-basis.md)
and [Hausdorff](../families/psi-spaces/values/t2.md). Apply the
[compact fibre criterion](one-point-compactification-strongly-frechet-compact-fibres.md)
to the [continuous injection into a Cantor square](psi-branches-submetrizable.md).
$\blacksquare$
