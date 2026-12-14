---
value: false
status: lean
lean: TopologyByExample.GraphProducts.RealProjectiveThreeSpace.nonhomogeneous
---
Write $G$ for the figure-eight, with loops $A$ and $B$ meeting at the vertex $w$, and $M$ for real projective three-space. Put $P=A\times M$ and $Q=B\times M$, so that the product is $P\cup Q$ and $P\cap Q=\{w\}\times M$. Collapsing $B$ to $w$ gives a retraction $r$ of the product onto $P$, and the fibre of $r$ over each point of $P\setminus Q$ is that single point. The space $P$ is the product of a circle and a manifold, hence a manifold, say of dimension $n$. Fix a point $p=(w,m)$ of $P\cap Q$ and a chart of $P$ around $p$ whose image contains the cube $[-4,4]^n$, with $p$ at the origin. Let $U$ be the open coordinate cube $(-1,1)^n$.

Suppose the product is homogeneous. As a compact CW-complex it is [finite-dimensional](../../theorems/cw-complex-compact-implies-finite-dimensional.md), so it is [strongly locally homogeneous](../../theorems/cw-complex-finite-dimensional-homogeneous-implies-strongly-locally-homogeneous.md). Hence $p$ has an open neighbourhood $V\subseteq r^{-1}(U)$ such that for any two points of $V$ some homeomorphism fixing every point outside $V$ takes the first to the second. Points $(u,m)$ with $u\in B\setminus\{w\}$ close to $w$ lie in $V$, so $V$ contains a point $q$ of $Q\setminus P$. Let $g$ be a homeomorphism that fixes every point outside $V$ and takes $q$ to $p$. Since $g$ is injective and $q\notin P$, the point $p$ is not in $g(P)$.

*The map $f=r\circ g|_P$ of $P$ into itself fixes every point outside $U$ and maps $U$ into $U$.* A point of $P\setminus U$ lies outside $r^{-1}(U)$, hence outside $V$, so $g$ and $r$ both fix it. As $g$ fixes the complement of $V$ pointwise, it maps $V$ onto $V$ and so maps $r^{-1}(U)$ into itself; hence $f(U)\subseteq U$.

*The map $f$ hits every point of $U$.* In coordinates, $\lVert f(v)-v\rVert_\infty<2$ for every $v$ in $K=[-4,4]^n$: both points lie in $U$ if $v\in U$, and $f(v)=v$ otherwise. For $y\in U$, the map $v\mapsto y+v-f(v)$ therefore sends $K$ into $K$, and by Brouwer's fixed-point theorem it has a fixed point $v$, which satisfies $f(v)=y$.

*Conclusion.* Let $y\in U\setminus Q$ and choose $v\in P$ with $f(v)=y$. The fibre of $r$ over $y$ is $\{y\}$, so $g(v)=y$. Thus $g(P)$ contains $U\setminus Q$. The set $\{w\}\times M$ has empty interior in $P$, so $p$ lies in the closure of $U\setminus Q$. But $g(P)$ is compact, hence closed, so $p\in g(P)$, a contradiction. $\blacksquare$
