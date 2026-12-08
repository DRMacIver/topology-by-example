---
name: 'Under $\mathsf{MA}(\sigma\text{-centred})$, compact Hausdorff spaces of cardinality at most continuum are sequentially compact'
kind: general
status: lean
axioms: [martins-axiom-sigma-centred]
lean: TopologyByExample.CompactHausdorff.maSigmaCentred_compact_t2_cardAtMostContinuum_seqCompact
concerns:
  properties: [compact, t2, cardinality-at-most-c, sequentially-compact]
references:
  - source: handbook-set-theoretic-topology
    locator: Chapter 3 (van Douwen), §3 and §6
  - source: kunen-1980-independence-proofs
    locator: Chapter II, §2
---
## Statement

Assume [Martin’s axiom for $\sigma$-centred posets](../axioms/martins-axiom-sigma-centred.md). Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space of [cardinality at most continuum](../properties/cardinality-at-most-c.md) is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Bell’s theorem (in its easy direction) shows that $\mathsf{MA}(\sigma\text{-centred})$ implies $\mathfrak{p} = \mathfrak{c}$, and hence $\mathfrak{t} = \mathfrak{c}$. The result therefore follows from the [$\mathfrak{t} = \mathfrak{c}$ sequential compactness theorem](tower-number-continuum-compact-t2-card-at-most-c-implies-sequentially-compact.md). $\blacksquare$
