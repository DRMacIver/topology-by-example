---
name: 'The five $\alpha$-properties coincide in strategically $k$-Menger groups'
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, strategically-k-menger, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Absorber.criterion
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
which is [strategically $k$-Menger](../properties/strategically-k-menger.md).
For each $k\in\{1,1.5,2,3,4\}$, $G$ satisfies $\alpha_k$ if and only
if both of the following hold.

* Every [compact](../properties/compact.md) subgroup has weight less than
  the [bounding number](bounding-dominating-splitting-numbers.md)
  $\mathfrak b$.
* The identity belongs to a sequentially open set with compact closure.
  A set is sequentially open if each sequence converging to one of its
  points is eventually in the set.

## Proof

The implications
[$\alpha_1\Rightarrow\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md),
[$\alpha_{1.5}\Rightarrow\alpha_2$](alpha-1-5-implies-alpha-2.md),
[$\alpha_2\Rightarrow\alpha_3$](alpha-2-implies-alpha-3.md) and
[$\alpha_3\Rightarrow\alpha_4$](alpha-3-implies-alpha-4.md)
reduce necessity to $\alpha_4$ and sufficiency to $\alpha_1$.

Assume $\alpha_4$. Each compact subgroup
[inherits $\alpha_4$](alpha-properties-hereditary.md), so
[its weight is less than $\mathfrak b$](compact-group-alpha-weight.md).
The [game argument](alpha-4-strategic-k-menger-group-compact-closure.md)
gives the required sequentially open set.

Conversely, the two conditions
[give $\alpha_1$ by taking ordered products](group-small-subgroups-alpha-1.md).
This direction uses no game hypothesis. $\blacksquare$
