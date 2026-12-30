---
name: 'Collapsing all Hausdorff images by adding points for ordered pairs'
kind: general
concerns:
  properties: [strongly-connected, t2, has-isolated-point]
status: lean
lean: TopologyByExample.OrderedCantorPairs.Extension.constant
---
## Statement

Let $X$ be a space with no [isolated points](../properties/has-isolated-point.md).
Keep $X$ open and add a new point $p_{ab}$ for every ordered pair of
distinct points $a,b\in X$. A set $U$ is open in the extension if
$U\cap X$ is open in $X$ and, for every $p_{ab}\in U$, this trace
contains punctured neighbourhoods of both $a$ and $b$.

Every continuous map from this extension into a
[Hausdorff](../properties/t2.md) space is constant.

## Proof

The punctured neighbourhood filter at $a$ is nontrivial, and under the
inclusion of $X$ it converges to both $a$ and $p_{ab}$.
Uniqueness of limits in the target forces any continuous map to agree
at these points. Applying the same argument at $b$ gives agreement
at $a,p_{ab},b$. This compares every pair of old points and accounts
for every new point. $\blacksquare$
