---
name: 'A single rational slope in higher dimension'
order: 27
when: [higher, splits]
status: lean
lean: TopologyByExample.BernsteinGroup.affine
---
## Statement

Suppose $\dim_{\mathbb R}V>1$ and $X$ splits every eligible closed
relation. Every self-homeomorphism of $X$ has the form
$x\mapsto qx+b$ on $X$ for a nonzero rational $q$ and $b\in V$.

## Proof

Take the [countable affine cover](affine-cover.md) associated with $h$.
Two distinct maps from that list can coincide at at most one input,
since equality at distinct $x,y$ implies $(q-q')(x-y)=0$, hence
$q=q'$ and equality of the intercepts.

Delete the exceptional countable set $B$ and all points of coincidence.
The remainder is [σ-connected](sigma-deletion.md).
On this remainder the sets where $h$ agrees with each of the listed
maps are disjoint, relatively closed by continuity, and cover the
remainder. One map therefore works everywhere on it.
The remainder is [still Bernstein](small-deletions.md) and thus
[dense](density.md) in $V$. By continuity the same formula holds on
all of $X$, and injectivity on a [nondegenerate space](../values/nondegenerate.md)
rules out zero slope. $\blacksquare$
