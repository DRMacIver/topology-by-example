---
name: A nondiscrete Fréchet–Urysohn factor obstructs complete normality
kind: transfer
operator: product
clauses:
  - [arg1.perfectly-normal, ~arg2.t1, ~arg2.frechet-urysohn, arg2.discrete, ~result.completely-normal]
  - [arg2.perfectly-normal, ~arg1.t1, ~arg1.frechet-urysohn, arg1.discrete, ~result.completely-normal]
status: lean
lean: TopologyByExample.not_completelyNormalSpace_prod_of_frechetUrysohn
lean_proof: |
  ⟨fun _ _ h ↦ by
    by_contra! hbad
    exact TopologyByExample.not_completelyNormalSpace_prod_of_frechetUrysohn hbad.1 hbad.2 h,
   fun _ _ h ↦ by
    by_contra! hbad
    exact TopologyByExample.not_completelyNormalSpace_prod_of_frechetUrysohn_left hbad.1 hbad.2 h⟩
---
## Statement

If $X$ is not [perfectly normal](../properties/perfectly-normal.md) and $Y$
is a nondiscrete [Fréchet–Urysohn](../properties/frechet-urysohn.md)
[T₁](../properties/t1.md) space, then $X\times Y$ and $Y\times X$ are not
[completely normal](../properties/completely-normal.md).

## Proof

There is a [sequence in $Y$ converging to a point different from every term](nondiscrete-frechet-urysohn-nontrivial-sequence.md).
The [convergent-sequence form of Katětov's theorem](katetov-product-not-completely-normal.md)
shows that $X\times Y$ is not completely normal. The coordinate interchange
$(x,y)\mapsto(y,x)$ is a homeomorphism, so $Y\times X$ is not completely
normal either. $\blacksquare$
