---
name: First-countable Lindelöf completely normal connected spaces with a countable dispersion set failing the countable chain condition
origin: here
literature_search: 'We checked porcupine spaces, Alexandroff duplicates of Knaster–Kuratowski fans, and cocountable wedges, without finding a ZFC example of a first-countable regular Lindelöf completely normal connected space with a countable dispersion set failing the countable chain condition or a theorem ruling one out.'
status: open
properties: [regular, t1, lindelof, completely-normal, countable-chain-condition, first-countable, connected, has-countable-dispersion-set]
combinations:
  - [regular, t1, lindelof, completely-normal, ~countable-chain-condition, first-countable, connected, has-countable-dispersion-set]
---
## Statement

Can one construct in ZFC a [regular](../properties/regular.md) [T₁](../properties/t1.md) [Lindelöf](../properties/lindelof.md) [completely normal](../properties/completely-normal.md) [first-countable](../properties/first-countable.md) [connected](../properties/connected.md) space with a [countable dispersion set](../properties/has-countable-dispersion-set.md) that fails the [countable chain condition](../properties/countable-chain-condition.md)?

## What is known

Every hypothesis in the combination is sharp. Dropping first countability yields the [cocountable wedge of rationally tilted sheets](../spaces/sheet-wedge-cocountable-large/index.md) and its continuum-sized counterpart. Dropping the countable dispersion set yields the [sequence porcupine over the real line](../spaces/sequence-porcupine/index.md), which is first countable, Lindelöf, completely normal, connected, and fails the countable chain condition. Dropping connectedness yields the [rational porcupine over the Cantor set](../spaces/rational-porcupine/index.md). Dropping the failure of the countable chain condition yields the [Knaster–Kuratowski fan](../spaces/knaster-kuratowski-fan/index.md).

Natural attempts to combine these properties meet sharp obstacles. A porcupine space over an uncountable spine is connected only if its arm is connected, which destroys the existence of a countable dispersion set. Taking a product of a connected dispersion space with a non-perfectly-normal compact non-ccc space such as the [Alexandroff duplicate of the Cantor set](../spaces/alexandroff-duplicate-cantor/index.md) violates complete normality by Katětov’s theorem. In a first-countable space with a dispersion point $p$, any uncountable family of pairwise disjoint nonempty open sets missing $p$ must have uncountably many members leaving some basic neighbourhood of $p$, forcing accumulation outside $p$ and colliding with Hausdorff separation or the Lindelöf property in porcupine-style constructions.

## Combinations decided

This question decides whether the following combination of properties is realised by a topological space in ZFC:

* [regular](../properties/regular.md), [T₁](../properties/t1.md), [Lindelöf](../properties/lindelof.md), [completely normal](../properties/completely-normal.md), [not satisfying the countable chain condition](../properties/countable-chain-condition.md), [first-countable](../properties/first-countable.md), [connected](../properties/connected.md), and [having a countable dispersion set](../properties/has-countable-dispersion-set.md).
