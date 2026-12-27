---
name: 'Products preserve σ-locally finite $\pi$-bases'
kind: transfer
operator: product
clauses:
  - [~arg1.sigma-locally-finite-pi-base, ~arg2.sigma-locally-finite-pi-base, result.sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.prod
---
## Statement

If $X$ and $Y$ have
[σ-locally finite $\pi$-bases](../properties/sigma-locally-finite-pi-base.md),
then so does their [product](../operators/product.md).

## Proof

Form the rectangles $U\times V$ with $U$ and $V$ from the two
$\pi$-bases. These refine every nonempty open rectangle and hence
every nonempty open set. Fix one locally finite family in each
factor. The rectangles formed from these families are locally
finite, since the product of neighbourhoods each meeting only
finitely many members meets only finitely many such rectangles.
There are countably many pairs of families. $\blacksquare$
