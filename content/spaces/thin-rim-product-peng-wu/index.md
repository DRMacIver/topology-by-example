---
name: Thin rim product over the Peng–Wu group plus an isolated point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThinProductPengWu.Baire
  module: TopologyByExample.Spaces.ThinProductPengWu
forms:
  subject: the thin rim product over the Peng–Wu group plus an isolated point
---
## Definition

Take the [thin rim tree](../thin-rim-tree/index.md) $R$ with its countable closed discrete set $P$ of apex ports, and form the quotient of $R \times (G \oplus \{*\})$ obtained by collapsing each fibre $\{p\} \times (G \oplus \{*\})$ ($p \in P$) to a single point, where $G$ is the [Peng–Wu group](../peng-wu-group/index.md) and $\{*\}$ is a single isolated point.

## Description

Because $R$ is a countable union of second-countable pieces and $G \oplus \{*\}$ is hereditarily Lindelöf, the quotient is [hereditarily Lindelöf](hereditarily-lindelof.md) and [normal](normal.md) (hence perfectly normal, Lindelöf, ccc, and countably tight). The isolated point $\{*\}$ produces an open copy of $R \setminus P$, making the space [second category](second-category.md) while keeping it [biconnected](biconnected.md), [without a dispersion point](has-dispersion-point.md), with a [countable dispersion set](has-countable-dispersion-set.md), [non-separable](separable.md), [non-sequential](sequential.md), [not sequentially discrete](sequentially-discrete.md), and of [cardinality $\mathfrak{c}$](cardinality-c.md).
