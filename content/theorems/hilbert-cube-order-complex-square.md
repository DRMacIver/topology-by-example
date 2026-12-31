---
name: A Hilbert cube square from an acyclic order complex
kind: general
concerns:
  spaces: [hilbert-cube]
  properties: [acyclic, compact, metrizable]
status: lean
lean: TopologyByExample.ConeSquare.OrderCone.square
---
## Statement

Let $K$ be the geometric realisation of the order complex of a finite
partially ordered set $S$. Write $Q=[0,1]^{\mathbb N}$ for the
[Hilbert cube](../spaces/hilbert-cube/index.md).
The *cone* $CB$ on a nonempty space $B$ is the quotient of
$[0,1]\times B$ identifying $\{0\}\times B$ to one point.
If $K$ is [acyclic](../properties/acyclic.md), then
$$
C(K\times Q)\times C(K\times Q)\cong Q.
$$

## Proof

*The cubical model.* Write $P=P(S)$ for the
[cubical cone](hilbert-cube-order-cone.md), $v$ for its origin
and $h(x)=\max_{i\in S}x_i$. Acyclicity implies $K$ is nonempty,
so this maximum exists. Identify $K$ with the vectors $w\in P$
with $\sum_i w_i=1$. The map
$$
(t,w)\longmapsto t\,w/h(w)
$$
identifies $CK$ with $P$. Away from the origin one recovers $t$
as $h(x)$ and $w$ as $x/\sum_i x_i$. The map is continuous and
surjective and collapses exactly the bottom face, so compactness
and the Hausdorff property give a homeomorphism from the quotient.
Adding the coordinates $tq$ in $Q$ gives the same identification
of $C(K\times Q)$ with
$$
\{(x,u)\in P\times Q:\forall i,\ u_i\le h(x)\}.
$$

*The pair of apices.* Splitting a vector into its two sets of coordinates
identifies $P(S+S)$ with $P\times P$, where $S+S$ is the ordinal sum.
A support is a chain precisely when both its parts are chains.
The origin goes to $(v,v)$. Thus $P\times P$ is a cone on the
[contractible order complex](order-complex-acyclic-join.md) of $S+S$.

For a cone with compact contractible base, let $H(z,s)$ contract the
base, starting at the identity. For $0<\delta<1$ replace the points of
height $t\le\delta$ by
$$
[t,z]\longmapsto [\delta,H(z,1-t/\delta)]
$$
and keep the remaining points fixed. At $t=0$ the value is independent
of $z$, and at $t=\delta$ the formulas agree. This gives continuous
maps missing the apex. In any compatible metric the diameter of the
part of height at most $\delta$ tends to zero by compactness. Hence
the maps approximate the identity uniformly, making $(v,v)$ a [Z-point](hilbert-cube-taper-square.md).

Finally $P\times Q\cong Q$ by the
[cubical cone theorem](hilbert-cube-order-cone.md). The
[square theorem for collapsing families of cubes](hilbert-cube-taper-square.md)
applies to $h$. $\blacksquare$
