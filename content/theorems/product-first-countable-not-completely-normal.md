---
name: A nondiscrete first-countable factor obstructs complete normality
kind: transfer
operator: product
clauses:
  - [arg1.perfectly-normal, ~arg2.t1, ~arg2.first-countable, arg2.discrete, ~result.completely-normal]
  - [arg2.perfectly-normal, ~arg1.t1, ~arg1.first-countable, arg1.discrete, ~result.completely-normal]
status: lean
lean: TopologyByExample.not_completelyNormalSpace_prod_of_firstCountable
lean_proof: |
  ⟨fun _ _ h ↦ by
    by_contra! hbad
    exact TopologyByExample.not_completelyNormalSpace_prod_of_firstCountable hbad.1 hbad.2 h,
   fun _ _ h ↦ by
    by_contra! hbad
    exact TopologyByExample.not_completelyNormalSpace_prod_of_firstCountable_left hbad.1 hbad.2 h⟩
---
## Statement

If $X$ is not [perfectly normal](../properties/perfectly-normal.md) and $Y$
is a nondiscrete [first-countable](../properties/first-countable.md)
[T₁](../properties/t1.md) space, then $X\times Y$ and $Y\times X$ are not
[completely normal](../properties/completely-normal.md).

## Proof

Every [first-countable space is Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md).
Apply the [product theorem for a nondiscrete Fréchet–Urysohn factor](product-frechet-urysohn-not-completely-normal.md).
$\blacksquare$
