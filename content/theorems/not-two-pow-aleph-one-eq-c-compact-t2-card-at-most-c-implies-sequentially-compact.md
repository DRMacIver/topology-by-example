---
name: Under $2^{\aleph_1} > \mathfrak{c}$, compact Hausdorff spaces of cardinality
  at most continuum are sequentially compact
kind: implication
hypotheses:
- compact
- t2
- cardinality-at-most-c
conclusion: sequentially-compact
status: lean
axioms:
- ~continuum-power-aleph-one
lean: TopologyByExample.CompactHausdorff.not_two_pow_aleph_one_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen), §6
---
## Statement

Assume that [$2^{\aleph_1} \neq \mathfrak{c}$](../axioms/continuum-power-aleph-one.md) (equivalently, $2^{\aleph_1} > \mathfrak{c}$). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space of [cardinality at most continuum](../properties/cardinality-at-most-c.md) is [sequentially compact](../properties/sequentially-compact.md).

## Proof

In ZFC, any non-sequentially-compact compact Hausdorff space $X$ has cardinality at least $2^{\mathfrak{t}} \ge 2^{\aleph_1}$ (since $\aleph_1 \le \mathfrak{t}$). Under $2^{\aleph_1} > \mathfrak{c}$, this forces $|X| > \mathfrak{c}$, contradicting $|X| \le \mathfrak{c}$. $\blacksquare$
