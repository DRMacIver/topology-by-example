---
name: Under $\mathfrak{p} = \mathfrak{c}$, compact Hausdorff spaces of cardinality
  at most continuum are sequentially compact
kind: implication
hypotheses:
- compact
- t2
- cardinality-at-most-c
conclusion: sequentially-compact
status: lean
axioms:
- pseudo-intersection-number-continuum
lean: TopologyByExample.CompactHausdorff.pseudoIntersectionNumber_eq_continuum_compact_t2_cardAtMostContinuum_seqCompact
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 3 (van Douwen), §3 and §6
---
## Statement

Assume that [$\mathfrak{p} = \mathfrak{c}$](../axioms/pseudo-intersection-number-continuum.md). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space of [cardinality at most continuum](../properties/cardinality-at-most-c.md) is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Since $\mathfrak{p} \le \mathfrak{t} \le \mathfrak{c}$ in ZFC, the hypothesis $\mathfrak{p} = \mathfrak{c}$ implies $\mathfrak{t} = \mathfrak{c}$. The result therefore follows directly from the [$\mathfrak{t} = \mathfrak{c}$ sequential compactness theorem](tower-number-continuum-compact-t2-card-at-most-c-implies-sequentially-compact.md). $\blacksquare$
