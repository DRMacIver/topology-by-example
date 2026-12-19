---
name: Countable images of deleted squares in metrizable spaces
kind: general
concerns:
  properties: [t2, metrizable]
status: lean
lean: TopologyByExample.DeletedSquare.MatchingsAccumulate.countable_range_metrizable
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) and suppose every
neighbourhood of $p\in X$ has countable complement. Let
$D\subseteq X\setminus\{p\}$ be dense. Suppose that every
uncountable family of pairs in $D^2$ off the diagonal with
distinct first coordinates and distinct second coordinates
has an accumulation point off the diagonal in $X^2$.
Then every continuous map from $\{(x,y)\in X^2:x\ne y\}$ into a
[metrizable](../properties/metrizable.md) space has countable range.

## Proof

The target is Hausdorff and its [diagonal](submetrizable-implies-gdelta-diagonal.md) is the intersection of
the open sets where the distance between coordinates is less than
$1/n$, for positive integers $n$. Thus the map has
[countable support](deleted-square-countable-support.md) and hence
[countable range](deleted-square-countable-range.md). $\blacksquare$
