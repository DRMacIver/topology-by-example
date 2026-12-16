---
name: Infinite-image maps on the incidence space
status: lean
lean: TopologyByExample.IncidenceCycles.infinite_image
order: 1
---
## Statement

Let $f$ be a continuous self-map of the [incidence space](../index.md)
with infinite image. Then $f$ preserves the type of each vertex and
maps edges to the corresponding edges between their images. If
$f(0,0)=(0,d)$, then
$$
f(i,n)=(i,n+d)\qquad(n>0).
$$

## Proof

The inverse image of a principal lower set under $f$ is closed and
proper, hence finite. Thus $f$ has finite fibres. The incidence order
is the specialisation order, since the principal lower sets are closed
and all closed sets are lower. Thus $f$ preserves this order.
Each vertex lies below infinitely many edges, so its image is a vertex.
Adjacent vertices therefore have equal or adjacent images.

For each $i$ choose a type $r(i)$ occurring infinitely often among
the images of the vertices of type $i$. Suppose $j\in R_i$ and a fixed
vertex of type $i$ has image of type $k$. This vertex is adjacent to
all sufficiently late terms of type $j$. Among their images, those
of type $r(j)$ have unbounded indices by finiteness of fibres. Only
finitely many vertices can point to any given vertex. Thus the fixed
image must have an outgoing edge to a vertex of type $r(j)$, giving
$r(j)\in R_k$.

Taking $k=r(i)$ shows that $r$ preserves the tournament. It must
be injective since every pair of distinct types is joined and there
are no loops. Thus it is an automorphism. The types $2,3,5$ of
outdegree three are fixed because their outdegrees within this triple
are $0,1,2$ respectively. Of the remaining types, only $4$ points to
$3$, and the edge between $0$ and $1$ distinguishes these last two.
Hence $r$ is the identity. Now the preceding argument gives
$R_i\subseteq R_k$. No two rows are comparable by inclusion, so $k=i$.
The image of each edge is forced by its two distinct endpoint images
and the orientation between their types.

Write $f(i,n)=(i,g_i(n))$. Following the two cycles
$0,5,3,2,0$ and $0,4,1,0$ gives
$$
\begin{aligned}
g_0(n)+1 &\le g_5(n+1)\le g_3(n+1)\le g_2(n+1)\le g_0(n+1)\\
&\le g_4(n+1)\le g_1(n+1)\le g_0(n)+1 .
\end{aligned}
$$
All terms agree, and induction gives the stated formula. $\blacksquare$
