---
name: Bounding dimension by maps with small fibre components
kind: general
status: lean
lean: TopologyByExample.MonotoneLight.coveringDimLe_of_small_fibres
concerns:
  properties: [compact, t2, finite-dimensional, connected]
---
## Statement

Let $X$ be [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
and $Y$ Hausdorff with [covering dimension](../properties/finite-dimensional.md)
at most $d$. Suppose that for each finite open cover of $X$ there is
a continuous map $f:X\to Y$ such that each connected component of
each fibre lies in a member of the cover. Then $X$ has covering
dimension at most $d$.

## Proof

For a given finite open cover $(U_i)$ choose such a map. Use the
[monotone–light factorisation](monotone-light-factorisation.md)
$f=q\circ p$, where $p:X\to Z$ is a continuous surjection with
connected fibres, $Z$ is compact Hausdorff and $q:Z\to Y$ is light.
By the [dimension bound for light maps](light-map-dimension-bound.md),
$Z$ has covering dimension at most $d$.

Each fibre of $p$ is connected and lies in a fibre of $f$, hence lies
in some $U_i$. Thus the sets
$$
V_i=Z\setminus p(X\setminus U_i)
$$
cover $Z$. They are open since $p$ is closed. Shrink them to an open
cover of multiplicity at most $d+1$. Its inverse image under $p$ has
the same multiplicity bound and shrinks $(U_i)$, since $p^{-1}(V_i)\subseteq U_i$.
$\blacksquare$
