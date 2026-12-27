---
name: 'Countability of Borel Menger sets and dominating images'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.borel_menger_countability_iff
references:
  - source: tsaban-2011-selection-survey
    locator: §3.3, Problem 3.4
---
## Statement

The following assertions are equivalent.

* Every subspace of $\mathbb R$ satisfying $S_{\mathrm{fin}}(\mathcal B,\mathcal B)$
  is countable.
* Every uncountable subspace of $\mathbb R$ admits a Borel map to
  $\mathbb N^{\mathbb N}$ with dominating range.

## Proof

Apply the [Borel image test](borel-selection-images.md) to each
uncountable subspace. Failure of the selection property is exactly
the existence of such a map. $\blacksquare$
