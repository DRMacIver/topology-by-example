---
name: Every regular space with a sigma-locally finite base is paracompact
kind: implication
hypotheses: [regular, sigma-locally-finite-base]
conclusion: paracompact
status: lean
lean: TopologyByExample.SizeThreeGapResolutions.paracompactSpace_of_regular_sigmaLocallyFiniteBase
---
## Statement

Every [regular](../properties/regular.md) space with a [$\sigma$-locally finite base](../properties/sigma-locally-finite-base.md) is [paracompact](../properties/paracompact.md).

## Proof

By the Nagata–Smirnov metrization construction, a regular space with a $\sigma$-locally finite base is pseudometrizable, and every pseudometrizable space is paracompact. $\blacksquare$
