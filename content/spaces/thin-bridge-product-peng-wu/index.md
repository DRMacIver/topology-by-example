---
name: Thin bridge product over the Peng–Wu group
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThinProductPengWu.Meagre
  module: TopologyByExample.Spaces.ThinProductPengWu
forms:
  subject: the thin bridge product over the Peng–Wu group
---
## Definition

Take the [thin bridge tree](../thin-bridge-tree/index.md) $C$ with its countable closed discrete set $P$ of apex ports, and form the quotient of $C \times G$ obtained by collapsing each fibre $\{p\} \times G$ ($p \in P$) to a single point, where $G$ is the [Peng–Wu group](../peng-wu-group/index.md).

## Description

Because $C$ is a countable union of second-countable pieces and $G$ is hereditarily Lindelöf, the product $C \times G$ and its closed-fibre quotient are [hereditarily Lindelöf](hereditarily-lindelof.md) and [normal](normal.md) (hence perfectly normal, Lindelöf, ccc, and countably tight). The quotient inherits [biconnectedness](biconnected.md), [no dispersion point](has-dispersion-point.md), a [countable dispersion set](has-countable-dispersion-set.md), [meagreness](second-category.md), [non-sequentiality](sequential.md), and [non-sequential-discreteness](sequentially-discrete.md) from $C$, while inheriting [non-separability](separable.md) from $G$, with [cardinality $\mathfrak{c}$](cardinality-c.md).
