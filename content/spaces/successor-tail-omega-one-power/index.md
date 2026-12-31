---
name: Countable power of the successor-tail ordinal
construction:
  operator: countable-power
  args: [successor-tail-omega-one]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "ℕ → TopologyByExample.OmegaOneEventualSuccessors.Space"
  module: TopologyByExample.Spaces.SuccessorTails.Profile
forms:
  subject: the countable power of the successor-tail ordinal
---
## Definition

Let $X$ be the [successor-tail topology on the first uncountable ordinal](../successor-tail-omega-one/index.md).
This is the space $X^{\mathbb N}$ of sequences of countable ordinals with the
[product topology](../../operators/countable-power.md).

## Description

The power has cardinality $\mathfrak c$. It contains all sequences of zeros and
ones, and since $X$ has [cardinality $\aleph_1\leq\mathfrak c$](../successor-tail-omega-one/cardinality-aleph-one.md),
its power has [cardinality at most $\mathfrak c$](../../theorems/countable-power-cardinality-at-most-c.md).

The power inherits [ω-boundedness](../../theorems/countable-power-omega-bounded.md),
[hyperconnectedness](../../theorems/countable-power-hyperconnected.md),
[punctiformity](../../theorems/countable-power-punctiform.md)
and [a KC square](../../theorems/countable-power-kc-square.md) from $X$.
Since it is hyperconnected, it is
[extremally disconnected](../../theorems/hyperconnected-implies-extremally-disconnected.md). The factor is
[nowhere locally compact](../successor-tail-omega-one/nowhere-locally-compact.md)
and nonempty, hence not compact. Its power is therefore
[nowhere locally compact](../../theorems/countable-power-polish-clauses.md).

A map from a compactly generated space into the power is continuous
[exactly when](results/compact-tests.md) it is continuous into the
[countable power of $\omega_1$ with the order topology](../omega-one-power/index.md).
