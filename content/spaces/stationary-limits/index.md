---
name: Countable ordinals with stationary second limits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.StationaryLimits.Space
  module: TopologyByExample.Spaces.General.Bundle30
forms:
  subject: the space of countable ordinals with stationary second limits
---
## Definition

On $X=\omega_1$ choose [labels](results/labels.md)
$\ell:\omega_1\to\omega_1$ such that every fibre meets every
closed unbounded subset of $\omega_1$ in the usual ordinal order.
A *ladder* at a nonzero limit ordinal $\alpha<\omega_1$ is a strictly
increasing sequence with supremum $\alpha$.

Declare $U\subseteq X$ open if for each $\alpha$ such that
$\alpha\in U$ or $\ell(\alpha)\in U$, every ladder at $\alpha$
is eventually in $U$. This condition is preserved by unions and
finite intersections. Thus a ladder at $\alpha$ converges both to
$\alpha$ and to $\ell(\alpha)$.

## Description

The space is [compact](compact.md) and [a $k_3$-space](k3-space.md).
Every proper [closed set is countable](results/closed-countable.md)
and every proper [retract is a singleton](results/retractions.md).
Nonetheless the space [fails well-filteredness](well-filtered.md)
because all final segments are compact.
