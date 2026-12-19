---
name: Components of open sets in regular strongly locally homogeneous spaces
kind: general
concerns:
  properties: [regular, strongly-locally-homogeneous, connected-quasicomponents, locally-connected]
status: lean
lean: TopologyByExample.StronglyLocallyHomogeneousSpace.component_mem_nhdsWithin
---
## Statement

Let $X$ be [regular](../properties/regular.md) and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
For $x\in X$ let $C$ be its connected component in $X$. If $U$ is an open
neighbourhood of $x$, then the component of $x$ in $U$ is a neighbourhood
of $x$ in $C$.

## Proof

Choose a closed neighbourhood $K$ of $x$ in $X$ with $K\subseteq U$.
The [open subspace $U$ is strongly locally homogeneous](open-subspace-strongly-locally-homogeneous.md).
Thus there is an open neighbourhood $V$ of $x$ inside $K$ such that
homeomorphisms of $U$ fixing $U\setminus V$ pointwise act transitively on $V$.

Suppose $y\in V\cap C$ lies outside the component of $x$ in $U$.
Since $U$ has [connected quasicomponents](strongly-locally-homogeneous-implies-connected-quasicomponents.md),
some set $A$ clopen in $U$ contains $x$ and misses $y$.
Choose a homeomorphism $h$ of $U$ fixing $U\setminus V$ pointwise with $h(x)=y$.
Then $B=A\setminus h^{-1}(A)$ is clopen in $U$, contains $x$ and misses $y$.

Outside $V$ the sets $A$ and $h^{-1}(A)$ agree, so $B\subseteq V\subseteq K$.
Hence $B$ is closed in $K$ and thus in $X$. It is open in $X$ because $U$ is open.
This contradicts the fact that [a clopen set containing $x$ contains $C$](preconnected-subset-clopen.md).
Thus $V\cap C$ lies in the component of $x$ in $U$. $\blacksquare$
