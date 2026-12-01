---
name: Continuous maps into Hausdorff biconnected spaces
kind: general
concerns: {properties: [biconnected, t2, connected, locally-connected]}
status: lean
lean: TopologyByExample.BiconnectedSpace.eq_of_continuous
---
## Statement

If $D$ is [connected](../properties/connected.md) and
[locally connected](../properties/locally-connected.md), and $X$ is
[Hausdorff](../properties/t2.md) and [biconnected](../properties/biconnected.md),
then $f(x)=f(y)$ for every continuous $f:D\to X$ and every $x,y\in D$.

## Proof

Suppose $f$ takes two different values $a,b$. For any open neighbourhood $U$ of
$a$, there is a connected subset of $U$ with at least two points. Otherwise,
at every point of $f^{-1}(\{a\})$, choose a connected open neighbourhood inside
$f^{-1}(U)$. Its image is connected and contains $a$, so it lies in $\{a\}$.
This makes the fibre of $a$ open. The fibre is also closed since $X$ is Hausdorff.
It contains a point and misses the fibre of $b$, contradicting connectedness of $D$.

The same holds for $b$. Choose disjoint open neighbourhoods of $a$ and $b$.
They contain two disjoint connected sets each with at least two points, which
is [impossible in a biconnected space](disjoint-connected-subsets-of-biconnected.md).
$\blacksquare$
