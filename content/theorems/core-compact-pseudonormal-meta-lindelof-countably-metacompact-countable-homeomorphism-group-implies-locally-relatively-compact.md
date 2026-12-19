---
name: Core-compactness in pseudonormal countably metacompact meta-Lindelöf spaces with a countable homeomorphism group
kind: implication
hypotheses: [countable-homeomorphism-group, pseudonormal, meta-lindelof, countably-metacompact, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.core_meta_countable
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md)
[countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space with
a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [core-compact](../properties/core-compact.md).
Then it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Fix $y$ in a class of topologically indistinguishable points. Swapping
$y$ with any point of that class preserves every open set, giving a
homeomorphism. The image of $y$ determines which point was chosen, so
the class is countable.

Every singleton has
[compact closure](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Countable metacompactness makes the closure countably compact, and the
meta-Lindelöf property reduces any open cover of it to a countable one.
Hence each singleton closure contains a
[countable closed class](countable-closed-classes-compact-point-closures.md).

Core-compactness and pseudonormality now give an
[open neighbourhood with compact closure](countable-closed-classes-pseudonormal-core-compact.md)
at every point. $\blacksquare$
