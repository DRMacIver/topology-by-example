---
name: 'A compact hereditarily realcompact space with $\alpha_3$ but without $\alpha_2$'
kind: general
concerns:
  properties: [compact, hereditarily-realcompact, alpha-3, alpha-2]
  spaces: [compact-psi-full-tree]
status: lean
lean: TopologyByExample.PsiPartitions.FullTree.compact_hereditary_three_not_two
---
## Statement

There is a [compact](../properties/compact.md)
[hereditarily realcompact](../properties/hereditarily-realcompact.md)
space with [$\alpha_3$](../properties/alpha-3.md) but without
[$\alpha_2$](../properties/alpha-2.md).

## Proof

Take the [one-point compactification of the Ψ-space of all binary branches](../spaces/compact-psi-full-tree/index.md).
The original Ψ-space is
[Hausdorff](../families/psi-spaces/values/t2.md)
with a [basis of compact open sets](../families/psi-spaces/values/compact-open-basis.md),
so it is [locally compact](compact-open-basis-implies-locally-compact.md)
and [completely regular](regular-weakly-locally-compact-implies-completely-regular.md).
It is [submetrizable](../spaces/psi-full-tree/submetrizable.md)
and [has cardinality at most $\mathfrak c$](../families/psi-spaces/values/cardinality-at-most-c.md),
hence is
[hereditarily realcompact](submetrizable-completely-regular-cardinality-at-most-2-to-c-implies-hereditarily-realcompact.md).

Its compactification is [compact](one-point-compactification-compact.md),
[hereditarily realcompact](one-point-compactification-hereditarily-realcompact.md)
and has [$\alpha_3$](one-point-submetrizable-alpha-3.md).
It is [strongly Fréchet–Urysohn](../spaces/compact-psi-full-tree/strongly-frechet-urysohn.md)
and thus [Fréchet–Urysohn](strongly-frechet-urysohn-implies-frechet-urysohn.md).
If it had $\alpha_2$, it would therefore be
[strictly Fréchet–Urysohn](frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md),
contrary to the [antichain argument](../spaces/compact-psi-full-tree/strictly-frechet-urysohn.md).
$\blacksquare$
