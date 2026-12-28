---
name: Lindelöf square
aliases: [square is Lindelöf]
role: secondary
counted: false
lean: (TopologyByExample.LindelofSquare X)
lean_invariant: TopologyByExample.LindelofSquare.invariant
forms:
  adjective: having a Lindelöf square
  predicate: has a Lindelöf square
  negation: does not have a Lindelöf square
  plural: have a Lindelöf square
  plural_negation: do not have a Lindelöf square
---
## Definition

A space $X$ has a **Lindelöf square** if its [product](../operators/product.md)
$X\times X$ with itself is [Lindelöf](lindelof.md).

## Motivation

The [Sorgenfrey line](../spaces/sorgenfrey-line/lindelof.md) is Lindelöf, while
[its square](../spaces/sorgenfrey-plane/index.md) fails to be Lindelöf.
By [projection](../theorems/lindelof-square-implies-lindelof.md)
a Lindelöf square forces the original space to be Lindelöf.
The [ω-Lindelöf property](../theorems/omega-lindelof-implies-lindelof-square.md)
controls the square and [every other finite power](../theorems/omega-lindelof-finite-powers.md).
