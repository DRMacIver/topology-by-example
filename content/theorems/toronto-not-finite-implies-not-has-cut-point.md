---
name: Infinite Toronto spaces have no cut point
kind: implication
hypotheses: [toronto, ~finite]
conclusion: ~has-cut-point
status: lean
lean: TopologyByExample.TorontoSpace.no_cut_point
cross_ids:
  pi-base: [T000815]
---
## Statement

An infinite [Toronto](../properties/toronto.md) space has no
[cut point](../properties/has-cut-point.md).

## Proof

Deleting one point preserves the cardinality of an infinite space.
In a Toronto space the punctured space is therefore homeomorphic to
the original space. In particular it remains connected if the original
space was connected. $\blacksquare$
