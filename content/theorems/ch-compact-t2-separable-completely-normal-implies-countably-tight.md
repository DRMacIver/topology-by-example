---
name: Under CH, separable completely normal compact Hausdorff spaces are countably
  tight
kind: implication
hypotheses:
- compact
- t2
- separable
- completely-normal
conclusion: countable-tightness
status: lean
axioms:
- ch
lean: TopologyByExample.CompactHausdorff.ch_compact_t2_separable_completelyNormal_countablyTight
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman) and Chapter 6 (Juhász)
---
## Statement

Assume [the continuum hypothesis](../axioms/ch.md). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [separable](../properties/separable.md) [completely normal](../properties/completely-normal.md) space is [countably tight](../properties/countable-tightness.md).

## Proof

Under the continuum hypothesis, $\aleph_1 = \mathfrak{c}$, so $2^{\aleph_1} = 2^{\mathfrak{c}} > \mathfrak{c}$. The result therefore follows directly from the [stronger exclusion under $2^{\aleph_1} > \mathfrak{c}$](not-two-pow-aleph-one-eq-c-compact-t2-separable-completely-normal-implies-countably-tight.md). $\blacksquare$
