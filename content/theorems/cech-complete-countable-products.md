---
name: 'Čech completeness in countable products'
kind: general
concerns:
  properties: [cech-complete]
status: lean
lean: TopologyByExample.CechCompleteSpace.pi
---
## Statement

A product $\prod_{n\in\mathbb N}X_n$ of
[Čech-complete](../properties/cech-complete.md) spaces is Čech complete.

## Proof

The product is Tychonoff. In each $X_n$ choose neighbourhoods $U^n_k(x)$
as in the [cover criterion](cech-complete-cover-criterion.md).
In the product take the neighbourhoods
$\pi_n^{-1}(U^n_k(x_n))$ of $x$, enumerating all pairs $(n,k)$.

If an ultrafilter contains one of these neighbourhoods for each pair,
its projection to $X_n$ contains a member of each neighbourhood cover
there. Thus every projected ultrafilter converges, so the original
ultrafilter converges in the product. $\blacksquare$
