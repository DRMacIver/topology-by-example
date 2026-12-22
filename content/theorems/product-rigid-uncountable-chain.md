---
name: A countable rigid space times an uncountable rigid chain is rigid
kind: transfer
operator: product
clauses:
  - [~arg1.countable, ~arg1.t0, ~arg1.rigid, ~arg2.t0, ~arg2.hereditarily-connected, ~arg2.rigid, arg2.countable, result.rigid]
lean_proof: |
  fun _ _ _ _ _ _ ↦ by
    by_cases h : Countable Y
    · exact Or.inl h
    · have : Uncountable Y := not_countable_iff.mp h
      exact Or.inr TopologyByExample.RigidChainProduct.rigid_of_countable
exchange: true
status: lean
lean: TopologyByExample.RigidChainProduct.rigid_of_countable
---
## Statement

Let $X,Y$ be [rigid](../properties/rigid.md) spaces with $X$
[countable](../properties/countable.md) and $Y$ uncountable and
[hereditarily connected](../properties/hereditarily-connected.md).
Then $X\times Y$ is rigid.

The same holds with the two factors exchanged.

## Proof

Both spaces are [T₀](rigid-implies-t0.md). Order their points by
$x\le y$ if $y\in\overline{\{x\}}$. The order on $Y$ is linear.
As in the [finite case](product-rigid-chain-action.md), the image of
a vertical line under a homeomorphism lies in one coordinate line.
Indeed, the interval between any two of its points is a chain, whereas
two comparable points differing in both coordinates would bound a
rectangle with incomparable corners.

No horizontal line contains an uncountable set. Thus vertical lines
map into vertical lines, and the inverse shows they are permuted.
Restricting the map and its inverse to a horizontal section and
projecting onto $X$ shows that the induced permutation of $X$ is a
homeomorphism. Rigidity makes it the identity. Rigidity of $Y$ then
fixes every point on each vertical line.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
