---
name: Attaching large rigid continua along a closed set
kind: general
status: lean
lean: TopologyByExample.Thickening.Attached.properties
concerns:
  properties: [dyadic, cardinality-at-most-2-to-c, path-connected, locally-connected]
  spaces: [large-rigid-dyadic-continuum]
---
## Statement

Let $K$ be the [large rigid dyadic continuum](../spaces/large-rigid-dyadic-continuum/index.md) and let $o\in K$ be the image of the zero vector. Let $X$ be a [compact](../properties/compact.md) [metrizable](../properties/metrizable.md) space and $S\subseteq X$ a nonempty closed set. Let
$$Y=(X\times\{o\})\cup(S\times K)\subseteq X\times K.$$

1. $Y$ is [dyadic](../properties/dyadic.md).
2. $Y$ has [more than $2^{\mathfrak c}$ points](../properties/cardinality-at-most-2-to-c.md).
3. If $X$ is [path connected](../properties/path-connected.md), then so is $Y$.
4. If $Y$ is [locally connected](../properties/locally-connected.md), then so is $X$.

## Proof

*$Y$ is dyadic.* The spaces $X$ and $S$ are compact and metrizable, so they are [dyadic](compact-metrizable-implies-dyadic.md). Since [$K$ is dyadic](../spaces/large-rigid-dyadic-continuum/dyadic.md), so are the [product](product-dyadic.md) $S\times K$ and the [disjoint sum](sum-dyadic.md) $X\sqcup(S\times K)$. The map from this sum to $Y$ that sends $x\in X$ to $(x,o)$ and is the inclusion on $S\times K$ is continuous and surjective. So $Y$ is compact and a continuous image of a Cantor cube. As a subspace of $X\times K$ it is Hausdorff.

*Cardinality.* For $s\in S$ the set $\{s\}\times K$ is contained in $Y$, and [$K$ has more than $2^{\mathfrak c}$ points](../spaces/large-rigid-dyadic-continuum/cardinality-at-most-2-to-c.md).

*Paths.* The continuum $K$ is [path connected](../spaces/large-rigid-dyadic-continuum/injectively-path-connected.md). So each point $(s,k)$ with $s\in S$ is joined in $\{s\}\times K$ to $(s,o)$. If $X$ is path connected, then any two points of $X\times\{o\}$ are joined in $X\times\{o\}$. So $Y$ is path connected.

*Local connectedness.* The projection $r\colon Y\to X$ is continuous, and $r(x,o)=x$ for every $x\in X$. If $U\subseteq X$ and $r^{-1}(U)$ is open, then $U$ is open, since it is the preimage of $r^{-1}(U)$ under the continuous map $x\mapsto(x,o)$. So $r$ is a quotient map. Let $Y$ be locally connected, let $U\subseteq X$ be open and let $C$ be a component of $U$. If $y\in r^{-1}(C)$, then the component of $y$ in $r^{-1}(U)$ has a connected image in $U$ that meets $C$, so it is contained in $r^{-1}(C)$. That component is open because $Y$ is locally connected. So $r^{-1}(C)$ is open, and hence $C$ is open. Therefore $X$ is locally connected. $\blacksquare$
