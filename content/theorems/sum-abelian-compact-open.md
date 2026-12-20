---
name: Compact-open group operations pass to an abelian sum
kind: transfer
operator: sum
clauses:
  - [~result.abelian-homeomorphism-group, ~arg1.compact-open-homeo-group, ~arg2.compact-open-homeo-group, result.compact-open-homeo-group]
status: lean
lean: TopologyByExample.IndependentProjection.compactOpen_sum_of_abelian
lean_proof: fun ha hx hy ↦ @TopologyByExample.IndependentProjection.compactOpen_sum_of_abelian X Y _ _ ha hx hy
---
## Statement

Suppose the [sum](../operators/sum.md) $X\sqcup Y$ has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If the [compact-open topology makes the homeomorphism groups of the summands
topological groups](../properties/compact-open-homeo-group.md), the same holds
for the sum.

## Proof

For a self-homeomorphism $h$ of the sum, write $p(h)$ for the map that acts
as $h$ wherever $h$ preserves the summand of a point and fixes all other points.
The [clopen subspace argument](sum-clopen-match-abelian.md) shows that
$p(h)$ is a homeomorphism. Every orbit meeting both summands is a
[pair](abelian-clopen-orbit-pair.md).

Let $(h_i)$ be an arbitrary net with $h_i\to\mathrm{id}$. For each compact $K$ the intersections
$K\cap X,K\cap Y$ are compact, so eventually $h_i$ sends the first into
$X$ and the second into $Y$. Thus $p(h_i)$ agrees with $h_i$ on $K$
eventually. It follows that $p(h_i)$ tends to the identity, and so do
its restrictions to both summands. The summands are open, so a compact-open
test on either summand is also one on the sum.

Given another net on the same directed set with $g_i\to\mathrm{id}$, the inverses $p(h_i)^{-1}$ and composites
$p(g_i)\circ p(h_i)$ tend to the identity on each summand and hence on the
sum, by splitting every compact test set as above. They agree eventually
on each compact $K$ with $h_i^{-1}$ and $g_i\circ h_i$, respectively.
Indeed on orbits contained in one summand the maps are unchanged. On every
two-point orbit meeting both summands and intersecting $K$, once both maps
preserve the sides at all points of $K$, both fix that orbit pointwise.

This proves continuity at the identity. Translations by fixed homeomorphisms
are continuous since images of compact sets are compact and inverse images
of open sets are open. Thus both operations are continuous everywhere.
$\blacksquare$
