---
name: Weak local compactness in pseudonormal submetacompact spaces with a torsion homeomorphism group
kind: implication
hypotheses: [torsion-homeomorphism-group, pseudonormal, submetacompact, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.weak_submeta_torsion
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md)
[submetacompact](../properties/submetacompact.md) space with
a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).
Then it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

An infinite class of topologically indistinguishable points would contain
distinct points $x_n$ indexed by $n\in\mathbb Z$. Shifting each $x_n$ to
$x_{n+1}$ and fixing all other points preserves every open set, giving
a homeomorphism of infinite order. Thus every such class is finite.

Submetacompactness makes each $\overline{\{x\}}$
[compact](t0-submetacompact-nonempty-implies-has-closed-point.md).
Indeed, every open set meeting this closure contains $x$, so a covering
refinement finite at $x$ gives a finite subcover of the closure.
Hence each singleton closure contains a
[countable closed class](countable-closed-classes-compact-point-closures.md).

Weak local compactness and pseudonormality now give an
[open neighbourhood with compact closure](countable-closed-classes-pseudonormal-weakly-locally-compact.md)
at every point. $\blacksquare$
