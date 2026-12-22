---
name: Controlling closed points in a product with an ultraconnected factor
kind: general
concerns: {properties: [artinian, t0, finite, ultraconnected, collectionwise-hausdorff, has-closed-point]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.controlled_closed_ultra
---
## Statement

Let $Y$ be an infinite [Artinian](../properties/artinian.md)
[T₀ space](../properties/t0.md) which is
[ultraconnected](../properties/ultraconnected.md) and
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
For every space $X$, each closed point of $X\times Y$ is
[controlled](commuting-marked-indiscrete-fibres.md). Thus some
point of the product, neither isolated nor closed, has stabilizer
contained in that of the closed point.

## Proof

A closed point $(x,y)$ has both coordinates closed. By
ultraconnectedness $y$ is the only closed point in $Y$ and lies in
the closure of every point. Since the isolated and closed points
form a finite set, we can choose $z$ outside this set. Then $(x,z)$
is neither isolated nor closed, and $(x,y)$ is the unique closed
point in its closure. Every homeomorphism fixing $(x,z)$ therefore
fixes $(x,y)$. $\blacksquare$
