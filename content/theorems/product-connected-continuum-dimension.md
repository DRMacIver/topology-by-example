---
name: Dimension of a product with a continuum in one factor
kind: transfer
operator: product
clauses:
  - [~arg1.metrizable, ~arg2.metrizable, ~result.dim-at-most-one, arg1.totally-disconnected, arg2.punctiform]
  - [~arg1.metrizable, ~arg2.metrizable, ~result.dim-at-most-one, arg1.punctiform, arg2.totally-disconnected]
status: lean
lean: TopologyByExample.PolishSpaces.prod_not_dimAtMostOne_of_not_totallyDisconnected_not_punctiform
lean_proof: >-
  ⟨fun a b h ↦ by
    let := a
    let := b
    exact or_iff_not_imp_left.mpr (fun hx ↦ Classical.byContradiction fun hy ↦
      TopologyByExample.PolishSpaces.prod_not_dimAtMostOne_of_not_totallyDisconnected_not_punctiform hx hy h),
  fun a b h ↦ by
    let := a
    let := b
    exact or_iff_not_imp_left.mpr (fun hx ↦ Classical.byContradiction fun hy ↦
      TopologyByExample.PolishSpaces.prod_not_dimAtMostOne_of_not_punctiform_not_totallyDisconnected hx hy h)⟩
---
## Statement

Let $X,Y$ be metrizable. If one factor contains a nondegenerate
connected subset and the other a nondegenerate compact connected
subset, their [product](../operators/product.md) has
[covering dimension](../properties/dim-at-most-one.md) greater than one.

## Proof

Take the closure $C$ of the connected subset and write $K$ for the
compact connected subset, exchanging the factors if necessary.
The product $C\times K$ is closed. If the original product had
dimension at most one, so would $C\times K$.

Choose distinct $p,q\in C$ and distinct $a,b\in K$. Take a continuous
$g:K\to[0,2\pi]$ with $g(a)=0$ and $g(b)=2\pi$. Prescribe the constant
$1$ on $C\times\{a,b\}$ and $\{p\}\times K$, and prescribe
$e^{ig(y)}$ at $(q,y)$. These maps agree on the overlaps and their
domains are closed. The [circle extension theorem](circle-extension-dimension-one.md)
gives a continuous extension $F:C\times K\to S^1$.

Consider the $x$ for which $F(x,\cdot)$ has a continuous real argument
vanishing at both $a$ and $b$. This condition is locally constant.
Indeed, for $z$ near $x$ the ratio $F(z,y)/F(x,y)$ lies in the open
right half-plane for every $y$, by compactness of $K$. Its principal
argument vanishes at $a,b$, so adding or subtracting it transfers the
condition between the two sections.

The condition holds at $p$, hence throughout $C$ by connectedness.
At $q$ any argument differs from $g$ by a continuous function into
$2\pi\mathbb Z$, constant by connectedness of $K$. It cannot vanish
at both ends. This contradiction proves the bound.
