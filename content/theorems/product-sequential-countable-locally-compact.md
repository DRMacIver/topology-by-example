---
name: Sequential products with a countable locally compact factor
kind: transfer
operator: product
clauses:
  - [~arg1.countable, ~arg1.locally-compact, ~arg1.sequential, ~arg2.sequential, result.sequential]
  - [~arg1.sequential, ~arg2.countable, ~arg2.locally-compact, ~arg2.sequential, result.sequential]
status: lean
lean: TopologyByExample.sequential_countable_prod_left
lean_proof: >-
  ⟨fun h k s t ↦ @TopologyByExample.sequential_countable_prod_left X Y _ _ h k s t,
  fun s h k t ↦ @TopologyByExample.sequential_countable_prod_right X Y _ _ s h k t⟩
---
## Statement

The [product](../operators/product.md) of two sequential spaces is
sequential if one factor is countable and locally compact.

## Proof

First let $K$ be a countable compact subset of $X$ and $A$ a
sequentially closed subset of $X\times Y$. Then
$$P_K(A)=\{y\in Y:(x,y)\in A\text{ for some }x\in K\}$$
is sequentially closed in $Y$. Indeed, if $y_n\in P_K(A)$ tends to
$y$, choose $x_n\in K$ with $(x_n,y_n)\in A$. Since $K$ is
[sequentially compact](compact-countable-implies-sequentially-compact.md),
a subsequence of $x_n$ tends to some $x\in K$. The corresponding
pairs converge to $(x,y)$, so $(x,y)\in A$ and $y\in P_K(A)$.

Now suppose both factors are sequential and $X$ is countable and locally
compact. Given $(x,y)\notin A$, the section $\{z:(z,y)\in A\}$ is
sequentially closed and hence closed in $X$. Choose a compact neighbourhood
$K$ of $x$ disjoint from this section. The set $P_K(A)$ is closed by
sequentiality of $Y$ and misses $y$. Thus $K\times(Y\setminus P_K(A))$
is a neighbourhood of $(x,y)$ disjoint from $A$. This proves that $A$
is closed. Interchanging the factors gives the other case. $\blacksquare$
