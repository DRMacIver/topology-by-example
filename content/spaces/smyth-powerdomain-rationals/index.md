---
name: Smyth powerdomain of the rationals
aliases: ['upper Vietoris hyperspace of $\mathbb{Q}$', '$\mathcal{P}_S(\mathbb{Q})$']
construction:
  operator: smyth-powerdomain
  args: [rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SmythPowerdomain ℚ
  module: TopologyByExample.Operators.ConsolidatedPart02
forms:
  subject: the Smyth powerdomain of the rationals
---
## Definition

The [Smyth powerdomain](../../operators/smyth-powerdomain.md) $\mathcal{P}_S(\mathbb{Q})$ of the [rational numbers](../rationals/index.md): the space of all nonempty compact subsets of $\mathbb{Q}$ with the upper Vietoris topology.

## Description

Because $\mathbb{Q}$ is second countable, regular, Hausdorff, and metrizable, $\mathcal{P}_S(\mathbb{Q})$ is a second-countable, sober, well-filtered Scott space. However, because $\mathbb{Q}$ is nowhere locally compact, $\mathcal{P}_S(\mathbb{Q})$ is neither core-compact (hence not locally compact) nor a Baire space.
