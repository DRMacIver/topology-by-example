---
name: 'Sequentiality from finite subproducts of sequentially compact spaces'
kind: general
concerns:
  properties: [sequential, sequentially-compact]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.CompactProducts.sequential_of_finite
---
## Statement

A countable product of
[sequentially compact](../properties/sequentially-compact.md)
spaces is [sequential](../properties/sequential.md) if all finite
subproducts are sequential.

## Proof

Let $A$ be sequentially closed in the product. For a finite set of
coordinates $J$ let $p_J$ be restriction to $J$.
If $p_J(a_n)\to u$ with $a_n\in A$, a subsequence of $(a_n)$
[converges in the product](countable-product-sequentially-compact.md).
Keep its limits off $J$ and prescribe $u$ on $J$. The same subsequence
converges to the resulting point, which therefore lies in $A$. This
shows that $p_J(A)$ is sequentially closed and hence closed.

If $x\in\overline A$, continuity gives $p_J(x)\in p_J(A)$ for
each finite $J$. Exhaust the coordinates by increasing finite sets
$J_n$ and choose $a_n\in A$ agreeing with $x$ on $J_n$.
Then $a_n\to x$, so $x\in A$. $\blacksquare$
