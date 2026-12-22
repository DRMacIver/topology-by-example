---
name: Products of totally disconnected and connected spaces that are not countable dense homogeneous
kind: transfer
operator: product
clauses:
  - [arg1.countable, ~arg1.totally-disconnected, ~arg1.separable, ~arg2.connected, ~arg2.separable, ~arg2.nondegenerate, ~result.countable-dense-homogeneous]
exchange: true
status: lean
lean: TopologyByExample.OpenProblems.Solutions.PolishRemainder.not_cdh_prod
lean_proof: "fun _ _ _ _ _ h ↦ by_contra fun hn ↦ TopologyByExample.OpenProblems.Solutions.PolishRemainder.not_cdh_prod hn h"
---
## Statement

Let $X$ be an [uncountable](../properties/countable.md) [totally
disconnected](../properties/totally-disconnected.md) [separable](../properties/separable.md) space
and $Y$ a [connected](../properties/connected.md) separable space with [at least two
points](../properties/nondegenerate.md). Then the [product](../operators/product.md) $X\times Y$ is
not [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

The same holds with the two factors exchanged.

## Proof

The components of $X\times Y$ are the sets $\{x\}\times Y$, so every homeomorphism permutes them.
Let $A\subseteq X$ and $B\subseteq Y$ be countable dense sets, with $B$ enlarged so that it has at
least two points. The countable set $D=A\times B$ is dense in $X\times Y$, and every component that
meets $D$ contains at least two of its points. Since $X$ is uncountable, there is a point $a\in
X\setminus A$. For $b\in B$ the set $D\cup\{(a,b)\}$ is countable and dense, and it has just one
point in the component $\{a\}\times Y$. No homeomorphism takes one of these sets to the other.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
