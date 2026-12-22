---
name: Weak local compactness gives closed compact neighbourhoods in coherent well-filtered compactly generated R₀ spaces
kind: implication
hypotheses: [r0, coherent, well-filtered, k2-space, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.locallyRelativelyCompact_of_r0_coherent_wellFiltered_compactlyGenerated
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md)
[$R_0$](../properties/r0.md) [$k_2$-space](../properties/k2-space.md).
If $X$ is [weakly locally compact](../properties/weakly-locally-compact.md)
then it is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every compact saturated subset $C$ of $X$ is closed. To see this,
take a continuous map $f$ from a compact Hausdorff space and let $t$
belong to the closure of $f^{-1}(C)$. For each closed neighbourhood $N$
of $t$, intersect $C$ with the saturation of $f(N)$. This saturation
is compact, since any open union covering $f(N)$ contains its saturation.
The intersections are compact by coherence, nonempty by the choice
of $t$, and form a filtered family of saturated sets. Well-filteredness
gives a common point $z$.

Every open neighbourhood of $f(t)$ contains $f(N)$ for some such $N$,
hence contains $z$. By $R_0$, $z$ and $f(t)$ are indistinguishable,
so $f(t)\in C$. The $k_2$ test gives closedness of $C$.

Now saturate a compact neighbourhood of each point. This gives a
closed compact neighbourhood. $\blacksquare$
