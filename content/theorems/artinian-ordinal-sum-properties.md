---
name: Extending an Artinian space by a second summand in specialisation order
kind: general
concerns:
  properties: [artinian, t0, has-generic-point, locally-finite, locally-countable, compact,
    countably-compact, lindelof, coherent, has-closed-point, ultraconnected, rigid,
    finite-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.ArtinianEnds.End.properties
---
## Statement

Let $Z,T$ be [Artinian](../properties/artinian.md) [T₀ spaces](../properties/t0.md)
with $T$ nonempty. Give their disjoint union $Y$ the following topology.
Its open sets are the open sets of $Z$ and the sets $Z\cup V$ with
$V$ open in $T$. Write $x\le y$ if $y\in\overline{\{x\}}$.

Suppose $Z$ starts with a chain of length $k+2$ for some $k\ge 0$,
meaning that its first $k+2$ points form a strictly increasing chain
lying below all remaining points. Then $Y$ has the same initial
chain and a [generic point](../properties/has-generic-point.md).
It is Artinian and T₀, with $|Y|=|Z|+|T|$.

* Local finiteness of $Y$ is equivalent to finiteness of $Z$ and
  local finiteness of $T$. The corresponding assertion holds for
  countability.
* For each of [compactness](../properties/compact.md),
  [countable compactness](../properties/countably-compact.md),
  the [Lindelöf property](../properties/lindelof.md),
  [ultraconnectedness](../properties/ultraconnected.md), existence
  of a closed point and existence of a nonempty countable closed set,
  $Y$ has the property precisely when $T$ does.
* The homeomorphism group of $Y$ is the direct product of those of
  $Z$ and $T$.
* The space $Y$ is [coherent](../properties/coherent.md) precisely
  when both summands are coherent and either $Z$ is compact or
  any two points of $T$ have a common lower bound in $T$.

## Proof

The inclusion of $Z$ is an open embedding and that of $T$ a closed
embedding. Each point of $Z$ lies strictly below each point of $T$.
This gives the assertions about the chain, the T₀ property and the
generic point, namely the first member of the chain. A descending
sequence of open sets stabilises on each summand, hence on $Y$.

A neighbourhood of a point in $T$ contains all of $Z$, and every
neighbourhood in $T$ becomes one in $Y$ on adjoining $Z$. This
gives both local cardinal bounds. The covering properties pass to
the closed subspace $T$. Conversely, in any open cover of $Y$, a
subfamily covering $T$ already covers $Z$.

Every nonempty closed subset of $Y$ meets $T$, and closed subsets
of $T$ are closed in $Y$. This gives the assertions about closed
points, countable closed sets and intersections of nonempty closed
sets. The remaining assertions follow from the
[group calculation](artinian-ordinal-sum-actions.md) and the
[coherence criterion](ordinal-sum-coherence.md). $\blacksquare$
