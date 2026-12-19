---
name: Representing metrizable Menger spaces by Menger sets of reals
kind: general
concerns:
  properties: [menger, metrizable, separable]
  spaces: [real-line, hilbert-cube, cantor-set]
status: lean
lean: TopologyByExample.CoverGames.exists_menger_real_surjection
---
## Statement

Every [metrizable](../properties/metrizable.md)
[Menger](../properties/menger.md) space is the continuous image of
a Menger subset of the real line.

## Proof

Let $X$ be such a space. It is
[Lindelöf](menger-implies-lindelof.md) and hence
[separable](lindelof-metrizable-implies-separable.md).
Choose an [embedding](../spaces/hilbert-cube/results/separable-metrizable-embeds.md)
$e\colon X\to Q$ into the Hilbert cube and a
[continuous surjection](hausdorff-alexandroff.md) $p\colon C\to Q$
from the ternary Cantor set. Form the relation
$$
R=\{(x,c)\in X\times C:e(x)=p(c)\}.
$$

The product $X\times C$ is [Menger](product-menger-compact.md)
because $C$ is compact. Since $Q$ is Hausdorff, $R$ is closed in
the product and is therefore [Menger](point-cover-games-closed-subspace.md).
Its projection $D$ onto $C$ is a
[Menger continuous image](selection-countable-continuous-images.md).

For $c\in D$ there is a unique $x$ with $(x,c)\in R$, since $e$ is
injective. The resulting map $c\mapsto x$ is continuous, being the
composition of $p|_D$ with the inverse of $e$ on $e[X]$. It is onto
because $p$ is onto. $\blacksquare$
