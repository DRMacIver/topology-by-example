---
name: 'Maps from compact Hausdorff spaces can avoid a closed discrete set of points with real charts'
kind: general
concerns:
  properties: [path-connected, locally-one-euclidean]
status: lean
lean: TopologyByExample.LineBridges.Punctures.replace
---
## Statement

Let $U$ be an open [path connected](../properties/path-connected.md)
subspace of $X$. Suppose $X\setminus U$ is discrete and each of
its points has an open neighbourhood in $X$ homeomorphic to an
open interval.

Let $A$ be closed in a compact Hausdorff space $K$. Every
continuous $f\colon K\to X$ with $f(A)\subseteq U$ agrees on
$A$ with some continuous $g\colon K\to U$.

## Proof

The compact image meets the closed discrete complement of $U$
in only finitely many points. We remove those points from the
image one at a time, keeping $f$ fixed on $A$ and introducing
no new points of the complement.

For one such point $x$, choose an open interval chart $V$
meeting $X\setminus U$ only at $x$, with coordinate $e$ taking
$x$ to $0$. The singleton $\{x\}$ is closed since it belongs to a
closed discrete subspace. By normality there is an open $L$ with
$$
f^{-1}\{x\}\subseteq L\subseteq\overline L
\subseteq f^{-1}(V)\setminus A.
$$
The coordinates of $f(\partial L)$ form a compact set missing
zero. Choose $a<0<b$ in the chart so that these coordinates
miss $(a,b)$.

Replace the inverse coordinate map on $[a,b]$ by a path in
$U$ from $e^{-1}(a)$ to $e^{-1}(b)$. This gives a continuous
map $q$ of the coordinate interval into $U$. Use $q\circ e\circ f$
on $\overline L$ and $f$ on $K\setminus L$. The two maps agree
on $\partial L$ and paste to a continuous map with the required
properties. $\blacksquare$

In particular a continuous map $A\to U$ extends to a continuous
map $K\to U$ if it extends to a continuous map $K\to X$.
