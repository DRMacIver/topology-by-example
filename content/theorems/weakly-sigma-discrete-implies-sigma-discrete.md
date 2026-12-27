---
name: "Weakly σ-discrete spaces are σ-discrete"
kind: implication
hypotheses: [weakly-sigma-discrete]
conclusion: sigma-discrete
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.sigmaDiscrete
---
## Statement

Every [weakly σ-discrete](../properties/weakly-sigma-discrete.md) space is [σ-discrete](../properties/sigma-discrete.md).

## Proof

Keep the countable cover by discrete sets and forget the condition on
the initial segments. $\blacksquare$
