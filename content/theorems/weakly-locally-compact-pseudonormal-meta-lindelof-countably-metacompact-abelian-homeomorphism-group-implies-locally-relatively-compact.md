---
name: Weak local compactness in pseudonormal countably metacompact meta-Lindelöf spaces with an abelian homeomorphism group
kind: implication
hypotheses: [abelian-homeomorphism-group, pseudonormal, meta-lindelof, countably-metacompact, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.weak_meta_abelian
---
## Statement

Suppose a [pseudonormal](../properties/pseudonormal.md)
[countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) space with
an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).
Then it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Three topologically indistinguishable points $a,b,c$ would give two
homeomorphisms, the transpositions $(a\,b)$ and $(b\,c)$, since each
preserves every open set. They do not commute, so each indistinguishability
class has at most two points.

Every singleton has
[compact closure](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md).
Countable metacompactness makes the closure countably compact, and the
meta-Lindelöf property reduces any open cover of it to a countable one.
Hence each singleton closure contains a
[countable closed class](countable-closed-classes-compact-point-closures.md).

Weak local compactness and pseudonormality now give an
[open neighbourhood with compact closure](countable-closed-classes-pseudonormal-weakly-locally-compact.md)
at every point. $\blacksquare$
