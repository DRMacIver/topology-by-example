---
name: A common final segment for separable parameters
status: lean
lean: TopologyByExample.ClubDiagonal.ordinal_stable_prod
order: 80
---
## Statement

Let $T$ be [separable](../../../properties/separable.md) and let
$Y$ be a [Hausdorff](../../../properties/t2.md) space with a
[$G_\delta$ diagonal](../../../properties/gdelta-diagonal.md).
If $f:X\times T\to Y$ is continuous, there is a countable ordinal
$b$ such that
$$
f(x,t)=f(y,t)\quad\text{whenever }x,y\ge b\text{ and }t\in T.
$$

## Proof

Choose a countable dense $D\subseteq T$. For each $t\in D$ the
slice $x\mapsto f(x,t)$ is [eventually constant](gdelta-diagonal-images.md).
Take a common bound $b$ for the countably many corresponding
ordinals. If $x,y\ge b$ then $f(x,-)$ and $f(y,-)$ agree on $D$.
Their equalizer is closed by Hausdorffness, hence is all of $T$. $\blacksquare$
