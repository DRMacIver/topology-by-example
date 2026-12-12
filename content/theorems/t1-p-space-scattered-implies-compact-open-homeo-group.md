---
name: The compact-open topology on the homeomorphism group of a scattered T₁ P-space
kind: implication
hypotheses: [t1, p-space, scattered]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.HarvestedImplications.compactOpenHomeoGroup_of_t1_pSpace_scattered
---
## Statement

Every [scattered](../properties/scattered.md) [T₁](../properties/t1.md)
[P-space](../properties/p-space.md) has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Each homeomorphism orbit contains a point isolated in that orbit by scatteredness.
Transitivity makes every point of the orbit isolated in it. Since evaluation at
a fixed point is continuous for the compact-open topology and takes values in
a discrete orbit, it is locally constant.

Every compact subset is itself a [P-space](p-space-subspace.md), hence
[finite](p-space-countably-compact-finite.md). Thus agreement with a given
homeomorphism on finitely many points suffices to keep a map in any prescribed
neighbourhood of it. To keep $g(f(x))$ fixed it suffices to fix the value of
$f$ at $x$ and that of $g$ at $f(x)$. To keep $f^{-1}(x)$ fixed it suffices to
fix the value of $f$ at $f^{-1}(x)$. These are open conditions by local
constancy, proving continuity of composition and inversion. $\blacksquare$
