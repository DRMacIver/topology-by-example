---
name: Weak local compactness in pseudonormal submetacompact spaces without injective convergent sequences
kind: implication
hypotheses: [~has-nontrivial-convergent-sequence, pseudonormal, submetacompact, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.weak_submeta_sequence
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md)
[submetacompact](../properties/submetacompact.md) space with
[no injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).
Then it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

An infinite class of topologically indistinguishable points would contain
an injective sequence. Every neighbourhood of a point in that class
contains the whole class, so the sequence would converge to each of its
points. Thus each class is finite.

Submetacompactness makes each $\overline{\{x\}}$
[compact](t0-submetacompact-nonempty-implies-has-closed-point.md).
Indeed, every open set meeting this closure contains $x$, so a covering
refinement finite at $x$ gives a finite subcover of the closure.
Hence each singleton closure contains a
[countable closed class](countable-closed-classes-compact-point-closures.md).

Weak local compactness and pseudonormality now give an
[open neighbourhood with compact closure](countable-closed-classes-pseudonormal-weakly-locally-compact.md)
at every point. $\blacksquare$
