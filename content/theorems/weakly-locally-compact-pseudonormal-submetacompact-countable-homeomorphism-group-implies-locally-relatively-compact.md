---
name: Weak local compactness in pseudonormal submetacompact spaces with a countable homeomorphism group
kind: implication
hypotheses: [countable-homeomorphism-group, pseudonormal, submetacompact, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.weak_submeta_countable
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md)
[submetacompact](../properties/submetacompact.md) space with
a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).
Then it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Fix $y$ in a class of topologically indistinguishable points. Swapping
$y$ with any point of that class preserves every open set, giving a
homeomorphism. The image of $y$ determines which point was chosen, so
the class is countable.

Submetacompactness makes each $\overline{\{x\}}$
[compact](t0-submetacompact-nonempty-implies-has-closed-point.md).
Indeed, every open set meeting this closure contains $x$, so a covering
refinement finite at $x$ gives a finite subcover of the closure.
Hence each singleton closure contains a
[countable closed class](countable-closed-classes-compact-point-closures.md).

Weak local compactness and pseudonormality now give an
[open neighbourhood with compact closure](countable-closed-classes-pseudonormal-weakly-locally-compact.md)
at every point. $\blacksquare$
