---
name: Chains along thick families are not countably paracompact
kind: general
concerns:
  properties: [countably-paracompact]
status: lean
lean: TopologyByExample.JonesChain.not_countablyParacompactSpace
---
## Statement

A [chain](../glossary/chain-along-thick-family.md) along a thick family is not [countably paracompact](../properties/countably-paracompact.md).

## Proof

The map $\kappa_0$ is a [closed embedding](chain-closed-copies.md), and so it maps the thick family of $Z$ to a [thick family](../glossary/thick-family.md) of the chain. A space with a thick family is [not countably paracompact](thick-family-not-countably-paracompact.md). $\blacksquare$
