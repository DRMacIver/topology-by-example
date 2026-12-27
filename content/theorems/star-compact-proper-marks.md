---
name: 'Star-compactness over a proper map with isolated marks'
kind: general
concerns:
  properties: [star-compact, countably-compact]
status: lean
lean: TopologyByExample.StarCover.starCompact_of_proper_marks
---
## Statement

Let $p:Y\to X$ be proper with a section $s:X\to Y$ such that
each singleton $\{s(x)\}$ is clopen. Then $Y$ is
[star-compact](../properties/star-compact.md) if and only if
$X$ is [countably compact](../properties/countably-compact.md).

## Proof

Star-compactness gives [pseudocompactness](star-compact-implies-pseudocompact.md),
so the [section criterion](pseudocompact-section-countably-compact.md)
applies.

Conversely, if $X$ is countably compact, the projection of any
sequence in $Y$ has a cluster point $x$. A point of $p^{-1}(x)$
must be a cluster point of the original sequence. Otherwise the
compact fibre could be covered by finitely many open sets meeting
only finitely many terms each. Since $p$ is closed, the complement of
the image of the complement of their union is a neighbourhood of $x$
meeting only finitely many projected terms. This is impossible.
Hence $Y$ is [countably compact](countably-compact-implies-strongly-star-compact.md)
and therefore [star-compact](strongly-star-compact-implies-star-compact.md). $\blacksquare$
