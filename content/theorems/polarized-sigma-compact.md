---
name: 'Polarized partitions on $\sigma$-compact spaces'
kind: general
concerns:
  properties: [sigma-compact, omega-menger]
status: lean
lean: TopologyByExample.PolarizedCovers.sigmaCompact
---
## Statement

Every [$\sigma$-compact](../properties/sigma-compact.md) space has the
[polarized partition relation](polarized-omega-covers.md) for
$\omega$-covers.

## Proof

A countable cover by compact sets gives a countable cover by relatively
compact sets. The [Markov rule for $\omega$-covers](markov-omega-selection.md)
gives a winning strategy for finite responses, so the
[strategy criterion](polarized-omega-strategy.md) applies. $\blacksquare$
