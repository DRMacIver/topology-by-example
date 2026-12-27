---
name: Powerfully Lindelöf
aliases: [Lindelöf countable power]
role: secondary
counted: false
lean: (TopologyByExample.PowerfullyLindelof X)
lean_invariant: TopologyByExample.PowerfullyLindelof.invariant
forms:
  adjective: powerfully Lindelöf
  predicate: is powerfully Lindelöf
  negation: is not powerfully Lindelöf
  plural: are powerfully Lindelöf
  plural_negation: are not powerfully Lindelöf
---
## Definition

A space $X$ is **powerfully Lindelöf** if its
[countable power](../operators/countable-power.md) $X^{\mathbb N}$ is
[Lindelöf](lindelof.md).

## Motivation

Projection gives [Lindelöfness in each finite power](../theorems/powerfully-lindelof-implies-omega-lindelof.md).
One way to prove the countable power Lindelöf is the
[Alster product theorem](../theorems/alster-implies-powerfully-lindelof.md),
which also applies to sequences of different Alster factors.
