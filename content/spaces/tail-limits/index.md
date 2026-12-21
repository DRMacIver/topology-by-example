---
name: Upper chain with continuum many limits
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.TailLimits.Space
  module: TopologyByExample.Spaces.TailLimits
forms:
  subject: the upper chain with continuum many limits
---
## Definition

Take $\mathbb N$ with the topology of upper sets and adjoin a point
$p_r$ for each $r\in\mathbb R$. Put
$$
T_n=\{k\in\mathbb N:k\ge n\},\qquad B(r,n)=\{p_r\}\cup T_n.
$$
At $k$ take $T_k$ as the least neighbourhood, and at $p_r$ take the
sets $B(r,n)$ as a neighbourhood base. These sets form a base for a
topology since the intersection of two tails is the tail with the
larger index, and the same rule applies at each added point.

## Description

All the added points are limits of the sequence of natural numbers.
The space is [contractible](contractible.md) and
[locally compact](locally-compact.md). It is
[subparacompact](subparacompact.md) and
[not meta-Lindelöf](meta-lindelof.md).
