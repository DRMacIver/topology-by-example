---
name: Pseudonormality of a product with a nonpseudonormal factor
kind: general
concerns: {properties: [pseudonormal, countable]}
status: lean
lean: TopologyByExample.ProductSeparation.pseudonormal_iff
---
## Statement

Suppose $X$ fails to be [pseudonormal](../properties/pseudonormal.md).
Then $X\times Y$ is pseudonormal if and only if every nonempty
closed subset of $Y$ is uncountable.

## Proof

If $K$ is a nonempty countable closed subset of $Y$, take disjoint
closed sets $A,B$ in $X$ that have no disjoint open neighbourhoods,
with $A$ countable. The sets $A\times K$ and $B\times K$ are disjoint
and closed, and the first is countable. Disjoint open neighbourhoods
would give disjoint open neighbourhoods of $A,B$ by taking sections at
any point of $K$.

Conversely, if every nonempty closed subset of $Y$ is uncountable,
the same holds in the product by taking a nonempty vertical section.
Thus the only countable closed set to separate is the empty set.
