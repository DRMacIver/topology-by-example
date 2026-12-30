---
name: Connected one-point compactification of the Kunen line on the unit interval under CH
construction: base
requires:
- ch
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.ConeKunenLine.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.ConeKunenLine.nontrivial
lean:
  type: TopologyByExample.ConeKunenLine.Space required_pos_ch
  module: TopologyByExample.Spaces.OstaszewskiFanOtherCones
references:
- source: juhasz-kunen-rudin-1976
  locator: §1, pp. 998–1001
  note: construction of the underlying refined topology
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman)
- source: pearl-2007-open-problems-ii
  locator: Katětov’s problem, pp. 197–199
forms:
  subject: the connected one-point compactification of the Kunen line on the unit interval under CH
---
## Definition

Assume [the continuum hypothesis](../../axioms/ch.md). Fix a dense Luzin subset $P = \{x_\alpha : \alpha < \omega_1\}$ of $[0, 1]$, refine $P$ into a locally compact, locally countable, hereditarily separable, perfectly normal, non-Lindelöf S-space $L$ whose compact clopen neighbourhoods lie inside initial segments, and take the one-point compactification $\alpha(L \times (0, 1])$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [hereditarily separable](../../properties/hereditarily-separable.md), [completely normal](../../properties/completely-normal.md), [Fréchet–Urysohn](../../properties/frechet-urysohn.md), of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet is [not first countable](../../properties/first-countable.md) and [not hereditarily paracompact](../../properties/hereditarily-paracompact.md).
