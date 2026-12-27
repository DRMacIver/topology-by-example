---
name: Splitting off a preimage in a two-set cover
kind: general
concerns: {properties: [path-connected, torsion-free-homology, trivial-first-homology]}
status: lean
lean: TopologyByExample.HomeomorphicOver.positive_bijective
---
## Statement

Let $p:X\to Y$ be continuous and $Y=U\cup V$ an open cover.
Write $U'=p^{-1}U$ and $V'=p^{-1}V$. Suppose $p:U'\to U$ is a
homeomorphism and $V'$ is nonempty and path connected. Take singular homology
over a commutative ring. For each $j>0$ suppose $H_j(V)=0$ and
there is a linear map $r_j:H_j(X)\to H_j(V')$ whose composite
with the map from $H_j(U')$ is zero and whose composite with
the map from $H_j(V')$ is the identity. Then
$$
(r_j,p_*):H_j(X)\longrightarrow H_j(V')\oplus H_j(Y)
$$
is an isomorphism for every $j>0$.

## Proof

Compare the two Mayer–Vietoris sequences by
[naturality](mayer-vietoris-boundary-naturality.md). Each class
on $U\cap V$ lifts uniquely to $U'\cap V'$. The image of this
lift in $H_i(V')$ is zero for $i>0$. Indeed its two inclusion
images agree in $H_i(X)$, so applying $r_i$ gives zero on the
first and the class in question on the second.

For $y\in H_j(Y)$ lift its boundary. The image in $H_{j-1}(U')$
vanishes since it does so in $U$. The image in $H_{j-1}(V')$ also
vanishes. In degree zero this follows because the augmentation
already vanishes on the first side and is injective on $H_0(V')$.
Thus the lift is itself the boundary of some $x\in H_j(X)$. The
difference $y-p_*x$ has zero boundary and comes from $U$ since
$H_j(V)=0$. Lift the correction through $U'$. Finally, classes
from $V'$ adjust the first component without affecting the second.

Conversely, let $x$ belong to the kernel. Its boundary vanishes
since $p$ is a homeomorphism over the overlap. The class therefore
comes from a pair of classes on $U'$ and $V'$. The second is
$r_j(x)=0$. The first projects to a class on $U$ coming from
$U\cap V$. Lift this overlap class. Its image on $U'$ is the
first class and its image on $V'$ vanishes as above. Exactness
gives $x=0$. $\blacksquare$
