---
name: Controlling closed points in a product with an initial chain in one factor
kind: general
concerns: {properties: [artinian, t0, collectionwise-hausdorff, has-closed-point]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.controlled_closed_initial
---
## Statement

Let $Y$ be an [Artinian](../properties/artinian.md)
[T₀ space](../properties/t0.md) which is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
Write $a\leq b$ when $b$ lies in the closure of $\{a\}$.
Suppose $Y$ starts with a finite strictly increasing chain of
length at least three, lying below every remaining point.

For every space $X$, each closed point of $X\times Y$ is
[controlled](commuting-marked-indiscrete-fibres.md). Thus some
point of the product, neither isolated nor closed, has stabilizer
contained in that of the closed point.

## Proof

The second point $z$ of the chain is neither isolated nor closed.
Every closed point lies above $z$. There can be at most one such
closed point, since two would form a closed discrete set but any
neighbourhoods of them would both contain $z$.

A closed point $(x,y)$ of the product has both coordinates closed,
as seen by restricting to sections. The point $(x,z)$ is neither
isolated nor closed. The only closed point in its closure is $(x,y)$,
since $x$ is closed and $y$ is the only closed point in $Y$.
Any homeomorphism fixing $(x,z)$ therefore fixes $(x,y)$.
$\blacksquare$
