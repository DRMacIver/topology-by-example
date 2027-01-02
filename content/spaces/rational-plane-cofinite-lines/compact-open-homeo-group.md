---
value: true
status: lean
lean: TopologyByExample.RationalLinePlane.compactOpenHomeoGroup
---
We show that the compact-open topology on the group $G$ of homeomorphisms is discrete.

*Lines are compact.* An open set that meets a line contains all but finitely many of its points.

*For every line $l$ there is a closed set $D$ that is disjoint from $l$ and meets all other lines.* Let
$l_0,l_1,\dots$ be an enumeration of the lines. For each $n$ with $l_n\not\subseteq l\cup\bigcup_{i<n}l_i$ choose a point
$d_n$ of $l_n$ outside this union, and let $D$ be the set of the chosen points. It is disjoint from $l$. The line $l_m$
contains no $d_n$ with $n>m$, so $D$ meets every line in a finite set and is closed. Let $l'\ne l$ be a line and $n$ the
least index with $l_n=l'$. Then $l'$ meets each of the lines $l$ and $l_i$, $i<n$, in at most one point. As $l'$ is infinite,
$d_n$ exists, and $d_n\in D\cap l'$.

*For every $g\in G$ and every line $l$ the set $\{f\in G:f(l)=g(l)\}$ is open.* [Homeomorphisms map lines onto
lines](countable-homeomorphism-group.md), so $g(l)$ is a line. Let $D$ be a closed set that is
disjoint from $g(l)$ and meets all other lines. Since $f(l)$ is a line for $f\in G$, we have $f(l)=g(l)$ if and only if
$f(l)\subseteq X\setminus D$. The set of these $f$ is open, as $l$ is compact and $X\setminus D$ is open.

*The topology is discrete.* Let $g\in G$, and let $N$ be the set of all $f\in G$ that satisfy $f(l)=g(l)$ for the four lines
$x=0$, $x=1$, $y=0$ and $y=1$. It is an open set. Each of the points $(0,0)$, $(1,0)$, $(0,1)$ and $(1,1)$ is the
intersection of two of these lines, so every $f\in N$ agrees with $g$ at these points. So
$g^{-1}f$ fixes the four points, and [a homeomorphism that fixes them is the identity](countable-homeomorphism-group.md). Hence $f=g$. So
$N=\{g\}$.

All maps between discrete spaces are continuous, so $G$ is a topological group. $\blacksquare$
