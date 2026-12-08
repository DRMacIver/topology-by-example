---
name: Completely normal first-countable compact S-space under CH
construction: base
requires:
- ch
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.LuzinCompactS.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.LuzinCompactS.nontrivial
lean:
  type: TopologyByExample.LuzinCompactS.Space required_pos_ch
  module: TopologyByExample.Spaces.CompactHausdorffBatch9LuzinCompactS
references:
- source: handbook-set-theoretic-topology
  locator: Chapter 7 (Roitman)
- source: pearl-2007-open-problems-ii
  locator: Katětov’s problem, pp. 197–199
forms:
  subject: the completely normal first-countable compact S-space under CH
---
## Definition

Assume [the continuum hypothesis](../../axioms/ch.md). Fix a dense Luzin subset $P = \{x_\alpha : \alpha < \omega_1\}$ of the Cantor set $C = 2^\omega$, refine $P$ by a two-sided locally compact locally countable S-space topology with compact clopen neighbourhoods $U(\alpha, k) \subseteq \{x_\beta : \beta \le \alpha\}$, and adjoin $C$ as a remainder with basic clopen neighbourhoods $(B(c, k) \times \{0\}) \cup ((P \cap B(c, k)) \setminus U(\alpha, 0))$ (deleting $U(\alpha, 0)$ only when $c = x_\alpha \in P$).

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [zero-dimensional](../../properties/zero-dimensional.md), [first countable](../../properties/first-countable.md), [hereditarily separable](../../properties/hereditarily-separable.md), [completely normal](../../properties/completely-normal.md), of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet is [not hereditarily paracompact](../../properties/hereditarily-paracompact.md), [not perfectly normal](../../properties/perfectly-normal.md), and [not scattered](../../properties/scattered.md).
