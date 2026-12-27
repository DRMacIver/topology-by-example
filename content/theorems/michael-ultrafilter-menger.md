---
name: 'Preserving the $U$-Menger property'
kind: general
status: lean
lean: TopologyByExample.MichaelScale.LindelofWithMenger.preserves_filter
concerns:
  properties: [menger, lindelof]
axioms: [dominating-number-aleph-one]
references:
  - source: kladz-duda-szewczak-zdomskyy-2026-scheepers
    locator: 'Theorem 6.1(1), pp. 10–11'
    note: 'The paper states the productive implication. The proof here needs only Lindelöfness of the test products.'
---
## Statement

Assume $\mathfrak d=\aleph_1$. If $X$ has Lindelöf product with
each Menger space, then it preserves the [$U$-Menger property](../families/complementary-michael-scales/results/selection.md)
in products for each free ultrafilter $U$. In particular, this holds
if all products of $X$ with Menger spaces are Menger.

## Proof

Every $U$-Menger space is Menger, since each point occurs in at least
one selected union. Apply the [ultrafilter product test](../families/complementary-michael-scales/results/products.md). $\blacksquare$
