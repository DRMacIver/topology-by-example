---
value: false
status: lean
lean: TopologyByExample.OpenProblems.Solutions.TbeOp5970.not_compactOpenHomeoGroup
---
Fix an irrational height $a$ between $0$ and $1$. The part of level zero above this height is clopen in that level, since the height function is continuous and misses $a$. Its image remains closed because the level is closed, and open because it misses both gluing sets. With the ordinary upper half-plane topology, this piece is homeomorphic to
$$
\mathbb{Q}\times\{q\in\mathbb{Q}:q>a\}.
$$
The compact-open group property passes to clopen subspaces by extending homeomorphisms by the identity. It also passes to factors of a nonempty Hausdorff product by acting trivially on the other factor and restricting back to a slice. It would therefore hold for [the rationals](../rationals/compact-open-homeo-group.md), where it fails.
