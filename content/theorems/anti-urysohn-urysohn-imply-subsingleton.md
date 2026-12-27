---
name: "The two closure conditions force triviality"
kind: implication
hypotheses: [anti-urysohn, urysohn]
conclusion: subsingleton
status: lean
lean: TopologyByExample.AntiUrysohnSpace.subsingleton
---
## Statement

An [anti-Urysohn](../properties/anti-urysohn.md) [Urysohn](../properties/urysohn.md) space has [at most one point](../properties/subsingleton.md).

## Proof

The identity map is [constant](anti-urysohn-maps-to-urysohn.md). $\blacksquare$
