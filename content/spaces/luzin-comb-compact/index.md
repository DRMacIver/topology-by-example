---
name: Connected completely normal first-countable compact S-space under CH
construction: base
requires:
- ch
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.LuzinCombCompact.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.LuzinCombCompact.nontrivial
lean:
  type: TopologyByExample.LuzinCombCompact.Space required_pos_ch
  module: TopologyByExample.Spaces.CompactHausdorffBatch12ConnectedT5
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman)
- source: pearl-2007-open-problems-ii
  locator: Katětov’s problem, pp. 197–199
forms:
  subject: the connected completely normal first-countable compact S-space under CH
---
## Definition

Assume [the continuum hypothesis](../../axioms/ch.md). Fix a dense Luzin subset $P = \{x_\alpha : \alpha < \omega_1\}$ of $[0, 1]$ and refine $P$ into a two-sided locally compact, locally countable, hereditarily separable, non-Lindelöf S-space $L$ with compact clopen neighbourhoods $U(\alpha, k) \subseteq \{x_\beta : \beta \le \alpha\}$. Form the comb compactification $(L \times (0, 1]) \sqcup ([0, 1] \times \{0\})$, where $L \times (0, 1]$ carries the open product topology and basic neighbourhoods of $(c, 0)$ have the form $(I(c, k) \times \{0\}) \cup (\pi^{-1}(I(c, k)) \times (0, 1/k)) \cup ((\pi^{-1}(I(c, k)) \setminus \mathrm{sub}(c)) \times [1/k, 1])$, deleting $U(\alpha, 0)$ only when $c = x_\alpha \in P$.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [first countable](../../properties/first-countable.md), [hereditarily separable](../../properties/hereditarily-separable.md), [completely normal](../../properties/completely-normal.md), of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet is [not hereditarily paracompact](../../properties/hereditarily-paracompact.md).
