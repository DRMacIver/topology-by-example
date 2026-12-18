---
name: Finitely generated total homology on a star forces trivial first homology on each branch
kind: transfer
operator: point-star
clauses:
  - [~result.finitely-generated-homology, arg1.trivial-first-homology]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.PointStar.trivial_of_fg
---
## Statement

If the [star of pointed copies](../operators/point-star.md) of a nonempty
space $X$ has [finitely generated total homology](../properties/finitely-generated-homology.md),
then $X$ has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

Apply the [finite generation result](point-star-finite-generation.md)
to first integral homology. $\blacksquare$
