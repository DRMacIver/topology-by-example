---
name: 'Preserving Hurewicz by testing all free ultrafilters'
kind: general
status: lean
lean: TopologyByExample.MichaelScale.preserves_of_all
concerns:
  properties: [menger, hurewicz, lindelof]
axioms: [dominating-number-aleph-one]
references:
  - source: kladz-duda-szewczak-zdomskyy-2026-scheepers
    locator: 'Theorem 6.1(2), pp. 10–11'
    note: 'The paper states the productive implication. The proof here needs only Lindelöfness of the test products.'
---
## Statement

Assume $\mathfrak d=\aleph_1$. Suppose that for each free ultrafilter
$U$ the product $X\times Z$ is Lindelöf whenever $Z$ is
[$U$-Menger](../families/complementary-michael-scales/results/selection.md).
Then $X\times Y$ is Hurewicz whenever $Y$ is Hurewicz.

## Proof

A Hurewicz space $Y$ is $U$-Menger for each such $U$. Hence
$X\times Y$ is $U$-Menger for each $U$ by the
[product test](../families/complementary-michael-scales/results/products.md).
The [test by all ultrafilters](../families/complementary-michael-scales/results/all.md)
gives the conclusion. $\blacksquare$
