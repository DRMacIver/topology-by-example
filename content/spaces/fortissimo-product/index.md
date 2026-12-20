---
name: 'Product of the $\aleph_1$ and $\aleph_2$ fortissimo spaces'
construction:
  operator: product
  args: [fortissimo-aleph-one, fortissimo-aleph-two]
lean:
  type: TopologyByExample.FortissimoProduct.Space
  module: TopologyByExample.Spaces.FortissimoProduct
forms:
  subject: 'the product of the $\aleph_1$ and $\aleph_2$ fortissimo spaces'
---
## Definition

Take the product $X\times Y$ of the
[fortissimo space of cardinality $\aleph_1$](../fortissimo-aleph-one/index.md)
and the [fortissimo space of cardinality $\aleph_2$](../fortissimo-aleph-two/index.md).
Write $X=\omega_1\cup\{p\}$ and $Y=\omega_2\cup\{q\}$, where
$\omega_1$ and $\omega_2$ are the first ordinals of the respective
cardinalities. In each factor all the ordinals are isolated and the
neighbourhoods of the extra point are the sets containing it with
countable complement.

Call $\{x\}\times Y$ the row at $x$ and $X\times\{y\}$ the column
at $y$.

## Description

The product is [strategically Rothberger](strategically-rothberger.md)
but [not 2-Markov Menger](2-markov-menger.md). Even when the
second player can win by choosing one open set on each turn,
allowing finitely many choices does not always suffice to reduce
the memory needed to the latest two covers and the turn number.

Both factors are [anticompact](../../families/fortissimo-spaces/values/anticompact.md),
so their [product is anticompact](../../theorems/product-anticompact.md).
It follows that the product is also
[strategically $k$-Rothberger](../../theorems/anticompact-strategically-rothberger-implies-strategically-k-rothberger.md).
