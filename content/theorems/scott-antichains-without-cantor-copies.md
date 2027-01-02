---
name: Compact antichains with a Cantor image and no Cantor copy
kind: general
concerns:
  properties: [first-countable, locally-compact, scott, d-space, contains-cantor-set]
status: lean
lean: TopologyByExample.ScottSequences.Bounded.layer_cantor
---
## Statement

Consider the [compact antichains $A_i$ below a sequence converging to every point](scott-bounded-sequence-antichains.md)
in the first-countable locally compact Scott dcpo constructed using
the double arrow. For each $i$ the following hold.

* A relatively closed subset of $A_i$ maps continuously onto
  [Cantor space](../spaces/cantor-set/index.md).
* Every continuous map from $A_i$ to Cantor space is constant.
* Every continuous map from Cantor space to $A_i$ has
  countable image. In particular $A_i$ [contains no Cantor set](../properties/contains-cantor-set.md).

## Proof

The first assertion follows from the
[cardinality dichotomy](compact-antichain-dichotomy.md), since $A_i$
is uncountable. For the second, consider a continuous map from $A_i$
to any Hausdorff space. A single sequence in $A_i$ converges
to every point of $A_i$. Its continuous image has every value of
the map as a limit, so uniqueness of limits gives the assertion.

For the third, $A_i$ consists of a countable set and a copy of the
[double arrow](../spaces/double-arrow/index.md) $D$. On this copy
the parameter $t\in D$ is read continuously. The two entries at
coordinate $i$ detect membership in open upper and lower rays,
respectively, and these rays generate the order topology.

Let $f:Z\to A_i$ be continuous with $Z$ second countable. Restrict
to the preimage of the copy of $D$ and read the parameter to obtain
a continuous map $g$ into $D$. Its domain has a countable base.
At each $t\in D$ at least one of the
[closed rays ending at $t$ is open](../spaces/double-arrow/contains-cantor-set.md).
For any value $t=g(z)$, choose a basic neighbourhood of $z$ mapped
inside that ray. Then $t$ is the least or the greatest value of $g$
on this basic neighbourhood. There are only countably many such values.
The remaining values of $f$ also form a countable set. $\blacksquare$

The proof shows that every continuous map from $A_i$ to a Hausdorff
space is constant, and that every continuous map from a second-countable
space to $A_i$ has countable image.

For every open $O$ containing $A_i$, the set $O\cap\overline{A_i}$
[does contain a Cantor copy](scott-cantor-antichain-closure.md),
still below $p_i$.
