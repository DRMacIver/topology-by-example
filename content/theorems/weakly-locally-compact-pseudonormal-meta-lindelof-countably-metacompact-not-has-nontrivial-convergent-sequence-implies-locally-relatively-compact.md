---
name: Weak local compactness in pseudonormal countably metacompact meta-Lindelöf spaces without injective convergent sequences
kind: implication
hypotheses: [~has-nontrivial-convergent-sequence, pseudonormal, meta-lindelof, countably-metacompact, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.weak_meta_sequence
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md)
[countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space with
[no injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).
Then it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

An infinite class of topologically indistinguishable points would contain
an injective sequence. Every neighbourhood of a point in that class
contains the whole class, so the sequence would converge to each of its
points. Thus each class is finite.

Every singleton has
[compact closure](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Countable metacompactness makes the closure countably compact, and the
meta-Lindelöf property reduces any open cover of it to a countable one.
Hence each singleton closure contains a
[countable closed class](countable-closed-classes-compact-point-closures.md).

Weak local compactness and pseudonormality now give an
[open neighbourhood with compact closure](countable-closed-classes-pseudonormal-weakly-locally-compact.md)
at every point. $\blacksquare$
