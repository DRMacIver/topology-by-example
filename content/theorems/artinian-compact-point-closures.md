---
name: 'Compactness of Artinian spaces with compact point closures'
kind: implication
hypotheses: [compact-point-closures, artinian]
conclusion: compact
status: lean
lean: TopologyByExample.ArtinianSpace.compact_of_point_closures
---
## Statement

An [Artinian](../properties/artinian.md) space with
[compact point closures](../properties/compact-point-closures.md)
is [compact](../properties/compact.md).

## Proof

Among the complements of closures of finite sets choose a minimal
one, say $X\setminus\overline F$. If this complement contained a
point $x$, adjoining $x$ to $F$ would give a smaller complement.
Thus $X=\overline F$ is a finite union of compact singleton closures. $\blacksquare$
