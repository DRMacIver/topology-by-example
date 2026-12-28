---
name: 'Crowded $T_0$ spaces with a σ-locally finite $\pi$-base are ω-resolvable'
kind: implication
hypotheses: [sigma-locally-finite-pi-base, t0, ~has-isolated-point]
conclusion: omega-resolvable
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.omegaResolvable
---
## Statement

Every [$T_0$](../properties/t0.md) space with a
[σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md)
and no [isolated point](../properties/has-isolated-point.md) is
[ω-resolvable](../properties/omega-resolvable.md).

## Proof

If there were a finite nonempty open set, take a minimal nonempty
open subset of it. This subset is a singleton, since an open set
distinguishing two of its points would cut out a smaller nonempty
open subset. Thus there would be an isolated point. The
[criterion for ω-resolvability](sigma-locally-finite-pi-base-omega-resolvable-criterion.md)
now applies. $\blacksquare$
