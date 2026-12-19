---
name: Closed images of compact sets by testing countable closed sets
kind: general
concerns:
  properties: [compact, countable, sequential, unique-sequential-limits]
status: lean
lean: TopologyByExample.isClosed_image_of_countable_closed_preimages
---
## Statement

Let $X$ be [sequential](../properties/sequential.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
and let $f\colon Y\to X$ be a map. If the inverse image of
each countable closed subset of $X$ is closed, the image of each
[compact](../properties/compact.md) subset of $Y$ is closed.

## Proof

Take a sequence in $f(K)$ converging to $x$, with $K$ compact.
Its range together with $x$ is a countable compact set $D$,
hence [sequentially compact](compact-countable-implies-sequentially-compact.md)
and [closed](sequential-unique-limits-sequentially-compact-closed.md).
The set $K\cap f^{-1}(D)$ is compact by the inverse image test.
On $f^{-1}(D)$ the restriction of $f$ is continuous, since for
each closed set $F$ we need only take the inverse image of
$F\cap D$. Thus $f(K)\cap D$ is compact. It too is countable and
therefore closed by the same argument. It contains the whole
sequence, so $x\in f(K)$. Sequentiality of $X$ finishes the proof.
$\blacksquare$
