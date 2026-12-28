---
name: A σ-discrete base in an anti-Urysohn space is countable
kind: implication
hypotheses: [anti-urysohn, sigma-discrete-base]
conclusion: second-countable
status: lean
lean: TopologyByExample.AntiUrysohnSpace.secondCountable
---
## Statement

An [anti-Urysohn](../properties/anti-urysohn.md) space with a
[σ-discrete base](../properties/sigma-discrete-base.md) is
[second countable](../properties/second-countable.md).

## Proof

Two nonempty open sets have a common point of their closures. Every
neighbourhood of that point meets both sets, so a discrete family of
open sets contains at most one nonempty member. A countable union of
such families is countable. $\blacksquare$
