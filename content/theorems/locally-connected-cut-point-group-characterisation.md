---
name: "Locally connected topological groups with a cut point"
kind: characterisation
hypotheses: [has-cut-point, admits-topological-group-structure, locally-connected]
spaces: [real-line]
status: lean
lean: TopologyByExample.CutGroups.line
---
## Statement

A [locally connected](../properties/locally-connected.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [cut point](../properties/has-cut-point.md) is homeomorphic to
the [real line](../spaces/real-line/index.md).

## Proof

Take a [continuous bijection](cut-point-group-coarser-line.md)
$f:G\to\mathbb R$. In any open neighbourhood $U$ of $x$ there is
a point $y$ with $f(y)>f(x)$. Otherwise
$f^{-1}((-\infty,f(x)])=U\cup f^{-1}((-\infty,f(x)))$ would be a
nonempty proper clopen subset. Similarly $U$ contains a point whose
value is below $f(x)$. If $U$ is connected, its image therefore
contains a neighbourhood of $f(x)$. Such sets $U$ form a neighbourhood
basis, so $f$ is open. $\blacksquare$
