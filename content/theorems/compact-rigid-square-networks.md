---
name: Paths and local connectedness in compact networks of rigid squares
kind: general
status: lean
lean: TopologyByExample.Cayley.Compact.Diagram.paths_and_localConnectedness
concerns:
  properties: [path-connected, locally-connected]
  spaces: [rigid-square]
---
## Statement

Let $K$ be the [rigid square](../spaces/rigid-square/index.md) and let $p(u)=(0,u)$ be the point of height $u\in[0,1]$ on the left edge of its base square. Let $B$ be a space and $E$ a [compact](../properties/compact.md) [totally separated](../properties/totally-separated.md) space. Let $s,t\colon E\to B$ and $m\colon E\to(0,1]$ be continuous, and suppose that every point of $B$ has uncountably many preimages under $s$ and uncountably many under $t$.

Let $N$ be the quotient of $E\times K$ in which $(e,p(m(e)))$ and $(f,p(m(f)))$ are identified whenever $s(e)=s(f)$, and $(e,p(0))$ and $(f,p(0))$ are identified whenever $t(e)=t(f)$. So the image of $\{e\}\times K$ is an *edge* joining a *source vertex* to a *target vertex*. The source vertices correspond to the points of $B$, and so do the target vertices, and no source vertex is a target vertex. Write $s(e)$ and $t(e)$ for the ends of the edge of $e$ as well. Call $N$ a *compact network of rigid squares*.

1. If for all $b,c\in B$ there is an $e\in E$ with $s(e)=b$ and $t(e)=c$, then $N$ is [path connected](../properties/path-connected.md).
2. If $E$ is nonempty, then $N$ is not [locally connected](../properties/locally-connected.md).

## Proof

Let $q\colon E\times K\to N$ be the quotient map.

*Paths.* The rigid square is [contractible](../spaces/rigid-square/contractible.md), hence [path connected](contractible-implies-path-connected.md). So any two points of the same edge are joined by a path. Every point of $N$ lies on an edge, so it is joined to a source vertex. Let $b$ and $b'$ be two source vertices. There are an edge from $b$ to the target vertex $b$ and an edge from $b'$ to the same target vertex. So $b$ and $b'$ are both joined to that target vertex, and hence to each other.

*Local connectedness.* Suppose that $N$ is locally connected and $E\neq\emptyset$. Let $Z\subseteq N$ be the set of points that are not vertices. For an open set $V\subseteq E$ let $Z_V$ be the set of points $q(e,x)\in Z$ with $e\in V$. Its preimage
$$\{(e,x)\in V\times K : x\neq p(m(e)),\ x\neq p(0)\}$$
is open, since $K$ is Hausdorff and $p$ and $m$ are continuous. So $Z_V$ is open in $N$. In particular $Z$ is open, and the map $\varepsilon\colon Z\to E$, $q(e,x)\mapsto e$, is continuous.

Since $E$ is totally separated, $\varepsilon$ is constant on every connected subset of $Z$. Let $f\in E$. Each point of $\varepsilon^{-1}(f)$ has a connected neighbourhood contained in $Z$, and this neighbourhood is contained in $\varepsilon^{-1}(f)$. So $\varepsilon^{-1}(f)$ is open in $N$.

Choose $x\in K$ different from $p(m(f))$ and $p(0)$. The map $e\mapsto q(e,x)$ from $E$ to $N$ is continuous. The point $q(e,x)$ lies in $\varepsilon^{-1}(f)$ if and only if $e=f$. So $\{f\}$ is open in $E$. Since $f$ was arbitrary, $E$ is discrete, and being compact it is finite. But $E$ is nonempty, and each point of $s(E)$ has uncountably many preimages under $s$. This is a contradiction. $\blacksquare$
