---
name: 'Initial ordinal of $\mathfrak c$'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.InitialOrdinal.continuum_nonempty}
lean:
  type: TopologyByExample.InitialOrdinal Cardinal.continuum
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the initial ordinal of $\mathfrak c$'
---
## Definition

Let $\kappa = \mathfrak c$, the cardinality of $\mathbb R$. Take the least ordinal of cardinality $\kappa$, viewed as the
set of all smaller ordinals, with its order topology.

## Description

This [ordinal space](ordinal-space.md) has [cardinality $\mathfrak c$](cardinality-c.md) and is
[not Lindelöf](lindelof.md). Hence it is
[ω-bounded](../../theorems/ordinal-space-not-lindelof-implies-omega-bounded.md).
