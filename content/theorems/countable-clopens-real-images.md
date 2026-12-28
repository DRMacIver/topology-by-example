---
name: Continuous real images of spaces with countably many clopen sets
kind: general
concerns:
  properties: [countably-many-clopen-sets, polish]
status: lean
lean: TopologyByExample.CountablyManyClopenSets.isGδ_range
---
## Statement

Suppose $X$ has [countably many clopen sets](../properties/countably-many-clopen-sets.md).
For every continuous $f\colon X\to\mathbb R$ the image $f[X]$
is a $G_\delta$ subset of $\mathbb R$.

## Proof

For $t\in\overline{f[X]}\setminus f[X]$, the sets
$$
U=\{x:f(x)<t\},\qquad V=\{x:f(x)>t\}
$$
are complementary and open, hence clopen. Since $t$ belongs to
$\overline{f[U]}\cup\overline{f[V]}$, it is either the greatest
element of $\overline{f[U]}$ or the least element of $\overline{f[V]}$.

Each clopen set supplies at most one endpoint of each kind, so
the image omits only countably many points of its closure. Deleting
a countable set from a closed subset of $\mathbb R$ gives a
$G_\delta$ set. $\blacksquare$
