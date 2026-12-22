---
value: true
status: lean
lean: TopologyByExample.SierpinskiDensity.anticompact
---
Suppose $K\subseteq S$ is infinite and compact. Since the inclusion
into the ordinary real line is [continuous](zero-dimensional.md), it
induces a homeomorphism of $K$ onto its image, by compactness and
the Hausdorff property of the line. In that image take a sequence of
distinct points $y_j$ converging to some $x\in K$, omitting $x$ itself.

Write $d_j=|x-y_j|$. For each $j\ge 0$ choose an open interval $I_j$
about $y_j$ with rational endpoints so small that
$$
\lambda(I_j)\le 2^{-j}d_j^2,\qquad
d_j/2\le |z-x|\le 2d_j \quad(z\in\overline{I_j}).
$$
Let $D=\mathbb R\setminus\bigcup_j I_j$. It is closed and contains
$x$. Away from $x$ the intervals are locally finite since $d_j\to 0$.
Hence every point of $D$ except possibly $x$ and the interval endpoints
is in its interior. The endpoints lie outside $S$.

Only intervals with $d_j\le 2r$ can meet $[x-r,x+r]$. Ignoring the
countably many possible boundary points gives
$$
\lambda\bigl([x-r,x+r]\setminus\operatorname{int}D\bigr)
\le\sum_{j\ge 0}2^{-j}(2r)^2=8r^2.
$$
Thus $S\cap D$ is a basic open neighbourhood of $x$ missing every
$y_j$. This contradicts convergence in $K$. $\blacksquare$
