---
name: The compact-open group operations are continuous for commuting homeomorphisms of a totally separated space
kind: implication
hypotheses: [totally-separated, abelian-homeomorphism-group]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.IndependentProjection.compactOpen_of_totallySeparated_abelian
---
## Statement

If a [totally separated](../properties/totally-separated.md) space has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
then the [compact-open topology makes that homeomorphism group a topological group](../properties/compact-open-homeo-group.md).

## Proof

Every orbit has [at most two points](totally-separated-abelian-orbit-pairs.md).
In particular every homeomorphism is its own inverse. For composition at
the identity, consider a compact set $K$ contained in an open set $U$.
If both $f$ and $g$ carry $K$ into $U$ then $g\circ f$ does too. Indeed
for $x\in K$ with $f(x)=x$ the image is $g(x)$, and otherwise the image
is one of the two points $x,f(x)$ of its orbit.

These tests generate the neighbourhoods of the identity, so composition
is continuous there. Left and right translations by fixed homeomorphisms
are continuous since inverse images of open sets are open and images
of compact sets are compact. Translating to and from the identity proves
continuity everywhere. $\blacksquare$
