---
name: Rigid supercontinuum upper-set sum
aliases: []
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: TopologyByExample.RigidSupercontinuumUpperSetSum.instNonempty
- condition: nontrivial
  status: lean
  lean: instance
  lean_proof: TopologyByExample.RigidSupercontinuumUpperSetSum.instNontrivial
lean:
  type: TopologyByExample.RigidSupercontinuumUpperSetSum
  module: TopologyByExample.Spaces.CuratedPruningPass2Spaces
forms:
  subject: the rigid supercontinuum upper-set sum
---
## Definition

Fix a well-order $(W, <)$ on $\mathcal{P}(\mathcal{P}(\mathcal{P}(\mathbb{R})))$ of cardinality $2^{2^{\mathfrak{c}}}$. Take the disjoint union $\bigsqcup_{\alpha \in W} \{\beta \in W : \beta \le \alpha\}$, where each fiber $\{\beta \in W : \beta \le \alpha\}$ carries the upper-set topology of the order.

## Description

This [Alexandrov](alexandrov.md), [$T_0$](t0.md), non-[$T_1$](t1.md), [disconnected](connected.md) space is [rigid](rigid.md), fails the [countable chain condition](countable-chain-condition.md), does not have [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md), and does not have [weight at most $\mathfrak{c}$](weight-at-most-c.md).
