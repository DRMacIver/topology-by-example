---
name: 'Strong fan tightness in countable products from a filter condition'
kind: general
concerns:
  properties: [countable-tightness, countable-strong-fan-tightness]
  operators: [countable-power, product]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.fan_pi
---
## Statement

Let $X_i$ be countably many spaces of
[countable tightness](../properties/countable-tightness.md).
Suppose that in each factor, for every $x_i$ in an open set $U_i$,
there are decreasing neighbourhoods $V_{i,n}$ of $x_i$ such that
every proper [filter](../glossary/filter-and-ultrafilter.md) with a countable member and containing all
$V_{i,n}$ has a cluster point in $U_i$. Then $\prod_i X_i$ has
[countable strong fan tightness](../properties/countable-strong-fan-tightness.md).

## Proof

Each finite subproduct has countable tightness by the
[binary product criterion](countable-tightness-cluster-product-test.md).
Hence the full product does too. As in the
[finite projection bound for tightness](tightness-of-arbitrary-products.md),
given $x\in\overline A$, project to each finite set of coordinates.
There countably many projected points witness the closure.
Lift them back to $A$ and take the union over the countably many
finite sets of coordinates. This countable set meets every basic
neighbourhood of $x$.

We verify the [criterion for strong fan tightness](clustering-selections-strong-fan.md).
Given $x$ in an open set $U$ of the product, take a basic box
$\prod_i U_i$ around $x$ inside $U$, with all $U_i$ open.
Choose $V_{i,n}$ as in the hypothesis and increasing finite sets
$F_n$ exhausting the coordinates. Let $W_n$ require membership
in $V_{i,n}$ for $i\in F_n$. These are decreasing neighbourhoods
of $x$.

Take $a_n\in W_n$ and an ultrafilter on $\mathbb{N}$ containing
all tails. For each $i$ its image under $n\mapsto a_n(i)$ contains
the countable range and every $V_{i,m}$. Hence it has a cluster
point $z_i\in U_i$. Since each projected filter is an ultrafilter,
it converges to $z_i$. The same ultrafilter on $\mathbb{N}$ thus
gives a limit $z\in U$ of $(a_n)$, and in particular a cluster
point there. $\blacksquare$
