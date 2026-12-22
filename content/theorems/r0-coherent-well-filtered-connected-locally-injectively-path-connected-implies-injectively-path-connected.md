---
name: Local injective path connectedness in connected coherent well-filtered R₀ spaces
kind: implication
hypotheses: [r0, coherent, well-filtered, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.injectivelyPathConnected_of_r0_coherent_wellFiltered
---
## Statement

Every [connected](../properties/connected.md)
[coherent](../properties/coherent.md) [well-filtered](../properties/well-filtered.md)
[$R_0$](../properties/r0.md) space that is
[locally injectively path connected](../properties/locally-injectively-path-connected.md)
is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Use topological indistinguishability in the
[splicing argument](t0-submetacompact-collectionwise-hausdorff-connected-locally-injectively-path-connected-implies-injectively-path-connected.md).
By $R_0$, comparable points are indistinguishable, and the section at
each point is its closure. Indistinguishable points have a common
specialisation. It remains to check closedness along pairs of paths.

Let $f,g$ be continuous maps from a compact Hausdorff space to $X$,
and suppose $t$ is in the closure of the set where their values are
indistinguishable. For each closed neighbourhood $N$ of $t$, intersect
the saturations of $f(N)$ and $g(N)$. These intersections are nonempty
by the choice of $t$, compact by coherence since saturation preserves
compactness, and saturated. They form a filtered family, so
well-filteredness gives a common point $z$.

Each open neighbourhood of $f(t)$ contains $f(N)$ for some $N$,
hence contains $z$. Likewise for $g(t)$. By $R_0$ both values are
indistinguishable from $z$, hence from one another. Apply this to
the two paths composed with the respective projections of the
parameter square. $\blacksquare$
