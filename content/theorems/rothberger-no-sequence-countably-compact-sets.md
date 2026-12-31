---
name: 'Countably compact subsets of Rothberger spaces without injective convergent sequences'
kind: general
concerns:
  properties: [rothberger, has-nontrivial-convergent-sequence, countably-compact, finite]
status: lean
lean: TopologyByExample.CoverGames.rothberger_finite_of_countablyCompact
---
## Statement

In a [Rothberger space](../properties/rothberger.md) with
[no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md),
every [countably compact](../properties/countably-compact.md) subset is
[finite](../properties/finite.md).

## Proof

If such a subset were infinite, choose an injective sequence in it.
Every subsequence has a cluster point in the subset, so also in the
ambient space. The [Rothberger subsequence theorem](rothberger-clustering-subsequences.md)
gives a convergent subsequence in the ambient space. This is still
injective, a contradiction. We need no information about whether its
limit belongs to the subset. $\blacksquare$
