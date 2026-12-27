---
name: 'Productively Scheepers implies productively Hurewicz'
kind: general
status: lean
lean: TopologyByExample.MichaelScale.LindelofWithScheepers.preserves
concerns:
  properties: [hurewicz, lindelof]
axioms: [dominating-number-aleph-one]
references:
  - source: kladz-duda-szewczak-zdomskyy-2026-scheepers
    locator: 'Theorem 6.1(3), pp. 10–11'
    note: 'The paper states the productive implication. The proof here needs only Lindelöfness of the test products.'
---
## Statement

Assume $\mathfrak d=\aleph_1$. If $X$ has Lindelöf product with each
[Scheepers space](../families/complementary-michael-scales/results/scheepers.md),
then its product with each Hurewicz space is Hurewicz. In particular
this holds if the product with each Scheepers space is Scheepers.

## Proof

Selections along a free ultrafilter give the
[Scheepers property](../families/complementary-michael-scales/results/scheepers.md).
Apply the [test for preserving Hurewicz](michael-all-hurewicz.md).
For the special case use that a Scheepers space is Menger, hence
Lindelöf. Indeed, given a sequence of covers, a single finite
subcover suffices if one exists, and otherwise the selected unions
cover every singleton. $\blacksquare$
