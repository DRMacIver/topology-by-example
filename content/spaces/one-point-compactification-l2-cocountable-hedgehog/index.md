---
name: 'One-point compactification of $\mathbb{R}^{\mathbb{N}}$ times the cocountable hedgehog of $\omega_1$ spines'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SatW2CocountableHedgehog.Space
  module: TopologyByExample.Spaces.OnePointCompactificationL2CocountableHedgehog
forms:
  subject: 'the one-point compactification of $\mathbb{R}^{\mathbb{N}}$ times the cocountable hedgehog of $\omega_1$ spines'
---
## Definition

Let $S$ be the *cocountable hedgehog* with $\omega_1$ spines: its underlying set is the disjoint union of a central vertex $p$ and $\omega_1$ spines $J_\alpha = \{\alpha\} \times (0, 1]$ for $\alpha < \omega_1$. A subset $U \subseteq S$ is open if:

- for every $\alpha < \omega_1$, the trace $\{t \in (0, 1] : (\alpha, t) \in U\}$ is open in $(0, 1]$;
- whenever $p \in U$, the set $\{\alpha < \omega_1 : J_\alpha \not\subseteq U\}$ is countable, and for every $\alpha < \omega_1$ there is $\varepsilon_\alpha > 0$ such that $\{\alpha\} \times (0, \varepsilon_\alpha) \subseteq U$.

Equip $\mathbb{R}^{\mathbb{N}}$ with the product topology and form the [one-point compactification](../../operators/one-point-compactification.md) $X^* = (\mathbb{R}^{\mathbb{N}} \times S) \cup \{\infty\}$ of the product $\mathbb{R}^{\mathbb{N}} \times S$.

## Description

The space $X^*$ is [compact](compact.md) and [$k_2$-Hausdorff](k2-hausdorff.md)—hence has [unique sequential limits](../../theorems/k2-hausdorff-implies-unique-sequential-limits.md)—but [not Hausdorff](t2.md) and [not KC](kc-space.md). Because coordinate rays in $\mathbb{R}^{\mathbb{N}}$ escape every compact subset of $\mathbb{R}^{\mathbb{N}} \times S$ and converge to $\infty$, the space is [injectively path connected](injectively-path-connected.md) and [locally injectively path connected](locally-injectively-path-connected.md), hence [path connected](../../theorems/injectively-path-connected-implies-path-connected.md) and [locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md).
