---
name: 'Finite powers detect hereditary separability of the countable power'
kind: general
concerns:
  properties: [hereditarily-separable]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.BooleanLuzin.hereditarilySeparable_countable
---
## Statement

If all finite powers of $X$ are
[hereditarily separable](../properties/hereditarily-separable.md),
then so is $X^{\mathbb N}$.

## Proof

Let $T\subseteq X^{\mathbb N}$. For each positive $n$, project $T$ onto
the first $n$ coordinates and take a countable dense subset of the
image. Lift its points to a countable subset $D_n\subseteq T$.

The union of the $D_n$ is countable. Every basic open set meeting
$T$ depends on only finitely many coordinates, all among the first
$n$ for some $n$. It therefore meets $D_n$. $\blacksquare$
