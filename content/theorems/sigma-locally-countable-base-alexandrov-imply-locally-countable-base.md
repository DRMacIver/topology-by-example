---
name: 'One neighbourhood for all the families'
kind: implication
hypotheses: [sigma-locally-countable-base, alexandrov]
conclusion: locally-countable-base
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.locallyCountable
---
## Statement

In an [Alexandrov space](../properties/alexandrov.md), a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
is [locally countable](../properties/locally-countable-base.md).

## Proof

For each point the least open neighbourhood is contained in every
neighbourhood witnessing local countability of one of the families.
Thus it meets only countably many members of each family, hence
of their countable union. $\blacksquare$
