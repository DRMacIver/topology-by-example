---
name: Weak local compactness in pseudonormal submetacompact spaces satisfying T₀
kind: implication
hypotheses: [t0, pseudonormal, submetacompact, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.weak_submeta_t0
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md)
[submetacompact](../properties/submetacompact.md) space satisfying
[the T₀ axiom](../properties/t0.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).
Then it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

By the T₀ axiom every class of topologically indistinguishable points
is a singleton.

Submetacompactness makes each $\overline{\{x\}}$
[compact](t0-submetacompact-nonempty-implies-has-closed-point.md).
Indeed, every open set meeting this closure contains $x$, so a covering
refinement finite at $x$ gives a finite subcover of the closure.
Hence each singleton closure contains a
[countable closed class](countable-closed-classes-compact-point-closures.md).

Weak local compactness and pseudonormality now give an
[open neighbourhood with compact closure](countable-closed-classes-pseudonormal-weakly-locally-compact.md)
at every point. $\blacksquare$
