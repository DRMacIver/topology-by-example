---
name: Finite powers of σ-compact spaces are Hurewicz
kind: implication
hypotheses: [sigma-compact]
conclusion: omega-hurewicz
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.of_sigmaCompact
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) space is
[Hurewicz in all finite powers](../properties/omega-hurewicz.md).

## Proof

The empty product is a singleton. By induction using
[products of σ-compact spaces](product-sigma-compact.md), each finite power
is σ-compact and hence [Hurewicz](sigma-compact-hurewicz.md). $\blacksquare$
