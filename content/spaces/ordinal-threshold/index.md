---
name: Countable ordinals with threshold neighbourhoods
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OrdinalThreshold
  module: TopologyByExample.Spaces.OrdinalThreshold
forms:
  subject: the space of countable ordinals with threshold neighbourhoods
---
## Definition

Write $\omega_1$ for the [first uncountable ordinal](../omega-one/index.md).
For each $\beta<\omega_1$ fix a finite-to-one map
$e_\beta\colon [0,\beta)\to\mathbb N$. Such maps exist since each
$[0,\beta)$ is countable.

Take isolated points $x_\beta$ for $\beta<\omega_1$ and additional points
$p_n$ for $n\in\mathbb N$. A neighbourhood base at $p_n$ consists of
the sets $\{p_n\}\cup A(\alpha,n)$ for $\alpha<\omega_1$, where
$$
A(\alpha,n)=\{x_\beta : \text{some }\gamma\in[\alpha,\beta)
                       \text{ satisfies } e_\beta(\gamma)\le n\}.
$$
Increasing $\alpha$ shrinks these sets, so the larger of two bounds
gives a neighbourhood contained in both.

## Description

The space is [ω-Rothberger](omega-rothberger.md), yet the second
player [has no winning strategy in the Menger game](strategically-menger.md).
[All countable subsets are closed](countable-sets-closed.md).
The space has [groupable ω-subcovers](omega-choose-groupable.md) and is [strongly Choquet](strongly-choquet.md).
It is [not Hausdorff](t2.md), has [a retract that is not closed](closed-retracts.md) and is
[not semiregular](semiregular.md).
