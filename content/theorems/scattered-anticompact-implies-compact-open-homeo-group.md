---
name: Scattered anticompact spaces have a compact-open topological homeomorphism group
kind: implication
hypotheses: [scattered, anticompact]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.HomeoGroups.scattered_anticompact_compactOpenHomeoGroup
---
## Statement

Every [scattered](../properties/scattered.md) [anticompact](../properties/anticompact.md)
space has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Write $G = \mathrm{Homeo}(X)$. For each $x \in X$, its orbit
$Gx = \{h(x) : h \in G\}$ has an isolated point by scatteredness. Every element of $G$
maps this orbit homeomorphically onto itself, and any point of the orbit can be carried
to any other. Thus every point of $Gx$ is isolated in $Gx$.

For $h \in G$, choose an open set $U$ meeting $Gx$ in $\{h(x)\}$ alone. Then the
condition $f(x) = h(x)$ on $f \in G$ defines the compact-open set
$S(\{x\}, U)$. Conversely, if $h \in S(K,V)$, then every $f$ agreeing with $h$ on $K$
also belongs to $S(K,V)$, and $K$ is finite by anticompactness. Thus agreement on
finite sets gives a neighbourhood base at each homeomorphism.

Let $F \subseteq X$ be finite. To keep $g \circ f$ unchanged on $F$, it suffices to
keep $f$ unchanged on $F$ and $g$ unchanged on $f(F)$. To keep $f^{-1}$ unchanged
on $F$, it suffices to keep $f$ unchanged on $f^{-1}(F)$. Both operations are
therefore continuous. $\blacksquare$
