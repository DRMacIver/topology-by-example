---
name: Positive homology of a connected sum with a split inclusion
kind: general
concerns: {properties: [torsion-free-homology, compact, t2, path-connected]}
status: lean
lean: TopologyByExample.CWConnectedSum.positive_homology
---
## Statement

Let $X,Y$ be compact Hausdorff spaces obtained by attaching an
$n$-cell to closed subspaces $A,B$ respectively, with $n\ge1$.
Use the [cylinder construction](cw-connected-sum-decomposition.md)
to form $C=X\mathbin{\#}Y$. For this construction we need only
the characteristic disks. Assume $B$ is path connected and that
over a commutative ring $R$ the maps $H_j(B;R)\to H_j(Y;R)$
have linear left inverses for $j>0$. Then
$$
H_j(C;R)\cong H_j(B;R)\oplus H_j(X;R)\qquad(j>0).
$$

## Proof

Let $x,y$ be the centres of the two cells. Projection $p:C\to X$
is a homeomorphism over $U=X\setminus\{x\}$. Every point of $U$
has a unique preimage, by uniqueness of the radial coordinates
on the punctured cell. Compactness of $C$ follows from its
description as a union of three compact images, so $p$ is closed
and remains closed on the full preimage of $U$.

The complementary open cell $V=X\setminus A$ is contractible.
Its preimage $V'$ identifies by the second projection with
$Y\setminus\{y\}$, hence retracts by deformation onto $B$ by
pushing the punctured disk to its boundary. The second projection
followed in homology by the given left inverse and then the
inclusion of $B$ into $V'$ therefore gives the identity on
$H_j(V';R)$. On $p^{-1}U$ the second projection lands in the
contractible open cell $Y\setminus B$, giving zero in positive
degrees. The [two-set splitting](homeomorphism-over-acyclic-complement-splitting.md)
now gives the asserted isomorphism. $\blacksquare$
