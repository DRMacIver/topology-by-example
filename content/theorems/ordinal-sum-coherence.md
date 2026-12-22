---
name: Coherence of an ordinal sum of topological spaces
kind: general
concerns: {properties: [coherent, compact]}
status: lean
lean: TopologyByExample.ArtinianEnds.End.coherent_iff
---
## Statement

Give the disjoint union of spaces $Z,T$ the topology consisting of
the open sets of $Z$ and the sets $Z\cup V$ with $V$ open in $T$.
The resulting space $Y$ is [coherent](../properties/coherent.md)
if and only if both $Z$ and $T$ are coherent and at least one
of the following holds.

* The space $Z$ is [compact](../properties/compact.md).
* For each pair $s,t\in T$ there is some $u\in T$ with
  $s,t\in\overline{\{u\}}$.

## Proof

A compact saturated subset of $Z$ is compact and saturated in
$Y$. Every saturated subset of $Y$ meeting $T$ contains $Z$.
In fact the compact saturated sets of this second kind are exactly
$Z\cup K$ for nonempty compact saturated $K\subseteq T$.
Restriction to the closed subspace $T$ preserves compactness and
saturation. In the other direction every open cover of $Z\cup K$
has a finite subfamily covering $K$, which then covers $Z$ too.
Saturation follows from the description of the open sets.

Coherence of $Y$ therefore gives coherence of $Z$. It also gives
coherence of $T$ by intersecting two sets of the second kind and
restricting to $T$. If $s,t$ have no common generalisation in
$T$, the saturations of their singletons in $Y$ are compact and
meet in exactly $Z$. Thus $Z$ must be compact.

Conversely, intersections involving a set of the first kind are
compact by coherence of $Z$ or because the other set contains
$Z$. For two sets of the second kind the intersection is compact
by coherence of $T$ if their upper parts meet. If those parts
are disjoint, no point in one has a common generalisation with
a point in the other, by saturation. The remaining intersection
is $Z$, compact by hypothesis. $\blacksquare$
