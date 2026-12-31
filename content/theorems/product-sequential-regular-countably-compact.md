---
name: 'Sequential products with a regular countably compact factor'
kind: transfer
operator: product
clauses:
  - [~arg1.sequential, ~arg1.regular, ~arg1.countably-compact, ~arg2.sequential, result.sequential]
exchange: true
status: lean
lean: TopologyByExample.Alpha.CompactProducts.sequential
lean_proof: >-
  fun _ _ _ _ ↦ TopologyByExample.Alpha.CompactProducts.sequential
---
## Statement

The [product](../operators/product.md) of two
[sequential](../properties/sequential.md) spaces is sequential
if one factor is [regular](../properties/regular.md) and
[countably compact](../properties/countably-compact.md).

## Proof

Let $X$ be the regular countably compact factor and $Y$ the other.
Take a sequentially closed $A\subseteq X\times Y$ and $(x,y)\notin A$.
The section of $A$ at $y$ is sequentially closed in $X$, hence closed.
Choose a closed neighbourhood $F$ of $x$ missing this section.

The projection $B=\pi_Y(A\cap(F\times Y))$ is sequentially closed.
Indeed, given $y_n\to z$ with $y_n\in B$, take $(x_n,y_n)\in A$
with $x_n\in F$. Since $X$ is
[sequentially compact](sequential-countably-compact-implies-sequentially-compact.md),
some subsequence of $(x_n)$ converges to a point $w$ of $F$.
Then $(w,z)\in A$, proving $z\in B$. Thus $B$ is closed in $Y$.
The neighbourhood $F\times(Y\setminus B)$ of $(x,y)$ misses $A$.
$\blacksquare$
