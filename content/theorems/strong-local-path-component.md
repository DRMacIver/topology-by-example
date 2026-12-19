---
name: Path components of open sets under strong local homogeneity
kind: general
concerns: {properties: [strongly-locally-homogeneous, open-path-components, locally-path-connected, t0]}
status: lean
lean: TopologyByExample.StrongLocalPaths.obstruction
---
## Statement

Let $X$ be [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md),
let $V$ be an open neighbourhood of $x$ and let $C$ be the path component
of $x$ in $V$. If $C$ is not a neighbourhood of $x$, then $C$ is the
whole path component of $x$ in $X$, and every point of $C$ belongs to
exactly the same open sets as $x$.

## Proof

Write $a\preceq b$ if $a\in\overline{\{b\}}$, so every open set
containing $a$ contains $b$. In this case $a$ and $b$ can be joined
inside $\{a,b\}$ by the path taking the value $a$ at time zero and
$b$ at all positive times.

Take a basic open neighbourhood $U\subseteq V$ of $x$ on which
homeomorphisms fixing $X\setminus U$ pointwise act transitively.
They preserve $V$. If $y\in C\setminus U$, a path from $x$ to $y$ in
$V$ could therefore be moved to a path from any point of $U$ to $y$
in $V$. This would give $U\subseteq C$, contrary to assumption.
Thus $C$ lies in every such $U$, so $x\preceq y$ for each $y\in C$.

Conversely, if $x\preceq y$, then $y\in V$, so the two-valued path
gives $y\in C$. Choose a homeomorphism $h$ as above taking $y$ to $x$.
Applying it to a path from $y$ to $x$ in $V$ gives $h(x)\in C$.
Hence $x\preceq h(x)$. Applying $h^{-1}$ gives $y\preceq x$.
This proves indistinguishability and shows $C\subseteq\overline{\{x\}}$.

For $z\preceq x$, a basic neighbourhood of $z$ as in the definition
of strong local homogeneity contains $x$. There is a homeomorphism $k$
taking $z$ to $x$. Now $x\preceq k(x)$, so the preceding paragraph
gives $k(x)\preceq x$. Applying $k^{-1}$ gives $x\preceq z$ and hence
$z\in C$. Thus $C=\overline{\{x\}}$ is closed in $X$.

For any path $p:[0,1]\to X$ starting at $x$, the set $p^{-1}(C)$ is
closed. It is also open. Each of its points has an interval neighbourhood
relative to $[0,1]$ mapping into $V$, and the whole interval then maps
into $C$ by path connectedness. Since $0\in p^{-1}(C)$, the entire
path lies in $C$. $\blacksquare$
