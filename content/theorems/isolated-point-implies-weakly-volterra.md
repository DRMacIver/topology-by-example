---
name: 'An isolated point suffices for the weak Volterra property'
kind: implication
hypotheses: [has-isolated-point]
conclusion: weakly-volterra
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.of_isolated
---
## Statement

Any space with an [isolated point](../properties/has-isolated-point.md) is
[weakly Volterra](../properties/weakly-volterra.md).

## Proof

Each dense set meets the open singleton at this point. The point therefore
lies in every dense $G_\delta$ set. $\blacksquare$
