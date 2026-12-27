---
name: Semilocal simple connectivity of open subspaces characterizes $LC^1$ under local path connectivity
kind: general
concerns:
  properties: [lc-one, semilocally-simply-connected, locally-path-connected]
status: lean
lean: TopologyByExample.LocalHomotopy.lcOne_iff_semiSimple_open
---
## Statement

A space $X$ is [$LC^1$](../properties/lc-one.md) if and only if it
is [locally path connected](../properties/locally-path-connected.md)
and all of its open subspaces are
[semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

Suppose $X$ is $LC^1$. Its path connected neighbourhoods form a
basis. For $x\in U$ with $U$ open, choose such a neighbourhood
$V\subseteq U$ on which every pair of paths with the same endpoints
is homotopic in $U$ relative to the endpoints. Taking one path
constant at $x$ verifies the semilocal condition in $U$.

Conversely, given any neighbourhood of $x$, take a smaller open
neighbourhood $U$. By semilocal simple connectivity in $U$, we may
choose a path connected neighbourhood $V\subseteq U$ of $x$ whose
loops based at $x$ contract in $U$. Given paths $p,q$ in $V$ with
the same endpoints, precede both by the same path from $x$ to their
source and append the same path from their target to $x$. The two
resulting loops are homotopic in $U$ relative to $x$. Cancelling
the added paths in the fundamental groupoid shows that $p$ and
$q$ are homotopic in $U$ relative to their endpoints. $\blacksquare$
