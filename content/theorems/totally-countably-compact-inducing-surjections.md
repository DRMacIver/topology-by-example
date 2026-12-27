---
name: 'Total countable compactness under inducing surjections'
kind: general
concerns:
  properties: [totally-countably-compact]
status: lean
lean: TopologyByExample.TotallyCountablyCompactSpace.induced_iff
---
## Statement

Let $f:X\to Y$ be a surjection and suppose the open sets in $X$ are
precisely the preimages of open sets in $Y$. Then $X$ is
[totally countably compact](../properties/totally-countably-compact.md) if and only if $Y$ is.

## Proof

*From $X$ to $Y$.* A [continuous surjection](totally-countably-compact-continuous-images.md)
preserves total countable compactness.

*From $Y$ to $X$.* For any sequence in $X$, some compact
$K\subseteq Y$ contains infinitely many terms of its image. Its preimage
is compact since every open cover of $f^{-1}[K]$ is the pullback of a
family of open sets covering $K$. A finite subcover of $K$ thus gives
a finite subcover of $f^{-1}[K]$. $\blacksquare$
