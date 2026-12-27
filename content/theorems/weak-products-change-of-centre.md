---
name: 'Changing the centre of a normal weak product'
kind: general
concerns: {properties: [regular, t1, normal, metacompact, first-countable, compact]}
status: lean
lean: TopologyByExample.WeakProduct.transfer_mixed
---
## Statement

Let $I$ be infinite and each $X_i$ a [regular](../properties/regular.md)
[T₁](../properties/t1.md) space with at least two points. Suppose
the [weak product](weak-products-normality.md) about some centre
$a$ is [normal](../properties/normal.md). Then the weak product
about $b$ is normal whenever at least one of the following holds
at each $i$.

- The point $b_i$ has a countable neighbourhood base.
- The space $X_i$ is compact, $b_i$ has character at most $|I|$
  and $X_i\setminus\{b_i\}$ is
  [metacompact](../properties/metacompact.md).

In particular normality is independent of the centre if all the
factors are [first countable](../properties/first-countable.md).

## Proof

For the [normality criterion](weak-products-normality.md) use
$L=I$. Its test spaces occur as closed subspaces of the weak
product about $a$, hence are normal. At each $b_i$ the required
point-finite family exists by the
[countable character construction](point-finite-families-countable-character.md)
or the [compact puncture criterion](point-finite-families-compact-punctures.md).
In the countable case use distinct indices in $I$ and fill all
spare places with empty sets. The criterion now gives normality
at $b$. $\blacksquare$
