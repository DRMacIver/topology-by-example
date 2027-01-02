---
name: Two ordinal chains with linked neighbourhoods
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwoOrdinalChains.Space
  module: TopologyByExample.Theorems.DomainQuasiNoeth
forms:
  subject: the space of two ordinal chains with linked neighbourhoods
---
## Definition

Take two disjoint copies $\{a_\alpha:\alpha<\omega_1\}$ and
$\{b_\alpha:\alpha<\omega_1\}$ of the
[countable ordinals](../../glossary/ordinal-and-cofinality.md).
At $b_\alpha$ take the least open neighbourhood
$$V_\alpha=\{b_\beta:\beta\ge\alpha\}.$$
At $a_\alpha$ take basic open neighbourhoods
$$U_{\alpha,\gamma}=\{a_\beta:\beta\ge\alpha\}
\cup\{b_\beta:\beta>\gamma\},$$
where $\gamma<\alpha$ or $\gamma=0$.

These sets form a base. Intersecting two sets of the second kind
takes the maximum in each index, and any intersection involving
a set of the first kind is again of the first kind.

## Description

Each chain has the upper-set topology. At a nonzero limit ordinal
$\lambda$, every neighbourhood of $a_\lambda$ contains some
$b_\beta$ with $\beta<\lambda$, although no particular such point
belongs to all those neighbourhoods. This prevents
[quasi-metrizability](quasi-metrizable.md).

The space is [first countable](first-countable.md),
[$T_D$](t-d.md), [Noetherian](noetherian.md) and [Baire](baire.md).
An increasing sequence in the second chain rules out
[convergent strong Choquet play](convergently-strongly-choquet.md).
