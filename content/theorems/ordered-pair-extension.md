---
name: 'Continuous maps from the ordered pair extension of a space without isolated points to Hausdorff spaces are constant'
kind: general
concerns:
  properties: [strongly-connected, t2, has-isolated-point]
status: lean
lean: TopologyByExample.OrderedCantorPairs.Extension.constant
---
## Statement

Let $X$ be a space. The *ordered pair extension* of $X$ is the set $X$
together with a new point $p_{ab}$ for every ordered pair of distinct
points $a,b\in X$. A set $U$ is open in the extension if $U\cap X$ is open
in $X$ and, for every $p_{ab}\in U$, the set $U\cap X$ contains punctured
neighbourhoods of both $a$ and $b$.

If $X$ has no [isolated points](../properties/has-isolated-point.md), then
every continuous map from its ordered pair extension to a
[Hausdorff](../properties/t2.md) space is constant.

## Proof

The punctured neighbourhood filter at $a$ is nontrivial, and under the
inclusion of $X$ it converges to both $a$ and $p_{ab}$.
Uniqueness of limits in the target forces any continuous map to agree
at these points. Applying the same argument at $b$ gives agreement
at $a,p_{ab},b$. This compares every pair of old points and accounts for every new point. $\blacksquare$

In particular the extension is
[strongly connected](../properties/strongly-connected.md).
