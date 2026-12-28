---
name: 'Preservation in products with $U$-Menger spaces'
order: 18
status: lean
lean: TopologyByExample.MichaelScale.LindelofWithFilter.preserves
axioms: [dominating-number-aleph-one]
---
## Statement

Assume $\mathfrak d=\aleph_1$ and let $U$ be a free ultrafilter. If $X\times Y$ is Lindelöf for every
$U$-Menger space $Y$, then every such product is itself $U$-Menger.

## Proof

Test $X\times Y$ by the [Lindelöf product test](test.md). For
each test family $A$, the [product theorem](finite.md) makes
$M(A)\times Y$ a $U$-Menger space. Hence
$X\times(M(A)\times Y)$ is Lindelöf by hypothesis. Permuting the
coordinates gives exactly the required test product. $\blacksquare$
