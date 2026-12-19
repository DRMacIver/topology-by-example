---
name: Core-compactness in pseudonormal submetacompact spaces with an abelian homeomorphism group
kind: implication
hypotheses: [abelian-homeomorphism-group, pseudonormal, submetacompact, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.core_submeta_abelian
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md)
[submetacompact](../properties/submetacompact.md) space with
an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [core-compact](../properties/core-compact.md).
Then it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Three topologically indistinguishable points $a,b,c$ would give two
homeomorphisms, the transpositions $(a\,b)$ and $(b\,c)$, since each
preserves every open set. They do not commute, so each indistinguishability
class has at most two points.

Submetacompactness makes each $\overline{\{x\}}$
[compact](t0-submetacompact-nonempty-implies-has-closed-point.md).
Indeed, every open set meeting this closure contains $x$, so a covering
refinement finite at $x$ gives a finite subcover of the closure.
Hence each singleton closure contains a
[countable closed class](countable-closed-classes-compact-point-closures.md).

Core-compactness and pseudonormality now give an
[open neighbourhood with compact closure](countable-closed-classes-pseudonormal-core-compact.md)
at every point. $\blacksquare$
