---
name: "A compact factorisation criterion for integral homology in dimension one"
kind: general
concerns: {properties: [compact, first-countable, t2, dim-at-most-one, torsion-free-homology]}
status: lean
lean: TopologyByExample.CurveHomology.of_compact_test
references:
  - {source: eda-kawamura-2000, locator: "Section 2, proof of Theorem 2.1", note: "Monotone–light factorisation argument for one-dimensional normal spaces."}
---
## Statement

Suppose every continuous map to $X$ from a compact first-countable
Hausdorff space factors through a Hausdorff space of
[dimension at most one](../properties/dim-at-most-one.md).
Then $X$ has [torsion-free integral homology](../properties/torsion-free-homology.md)
and $H_i(X;\mathbb Z)=0$ for all $i\ge2$.

## Proof

Let $i>0$ and $v\in H_i(X;\mathbb Z)$. If $v$ is torsion, take $n>0$
with $nv=0$. For a general class take $n=0$. By
[lifting the class and its relation](finite-homology-support.md)
there are a compact metrizable, locally path connected, semilocally
simply connected space $A$, a map $f:A\to X$ and a class $w$ with
$f_*w=v$ and $nw=0$. The fundamental groups of $A$ are
[finitely generated](compact-hausdorff-locally-path-connected-semilocally-simple-fg-fundamental.md).

Factor $f$ through a Hausdorff space $B$ of dimension at most one.
Apply [monotone–light factorisation](monotone-light-factorisation.md)
to the map $A\to B$, obtaining
$$
A\xrightarrow{p}Y\xrightarrow{q} B\longrightarrow X.
$$
Here $Y$ is compact Hausdorff, $p$ is onto with connected fibres and
$q$ has totally disconnected fibres. By the
[dimension bound for light maps](light-map-dimension-bound.md),
$Y$ has dimension at most one. It is therefore
[locally without circles](monotone-small-circles.md).

By the [local homology criterion](local-circle-homology.md), $p_*w=0$
whenever $i\ge2$ or $n>0$. In either case $v=0$ by functoriality.
Degree zero is free abelian on the path components. $\blacksquare$
