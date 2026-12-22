---
name: The degree shift in the periodic double
status: lean
lean: TopologyByExample.PeriodicDouble.shifted
order: 2
---
## Statement

For $n\ge 1$, $H_{n+1}(D;\mathbb Z)$ is isomorphic to
$H_n(S;\mathbb Z)$, where $S$ is the
[two-sided tower of circles](../../circle-tower/index.md).

## Proof

The image of $\pi_1(T)$ in $G=\langle a,s\mid sas^{-1}=a^2\rangle$ is the kernel
of the exponent of $s$. Every element of $G$ has the form $s^{-m}a^ks^n$
with $m,n\ge0$, and it lies in the kernel exactly when $m=n$. The elements
$a_n=s^{-n}as^n$ have infinite order and satisfy $a_{n+1}^2=a_n$.
Thus the kernel is isomorphic to $\mathbb Z[1/2]$. The fundamental group of $S$ is
[abelian](../../circle-tower/abelian-fundamental-group.md), so it equals the first homology group.
This is the [increasing union](../../circle-tower/finitely-generated-homology.md) of infinite
cyclic groups, each of index two in the next, and so it is isomorphic to $\mathbb Z[1/2]$ as well.

Both $T$ and [$S$](../../circle-tower/aspherical.md) are path connected and
aspherical. The integral homology of such a space depends only on its fundamental
group. Indeed, marking each simplex by a path class from the
basepoint to its first vertex gives a
[free resolution](../../../theorems/aspherical-marked-resolution.md)
of the trivial module over the group ring. Any two such resolutions are
equivariantly chain homotopy equivalent, and passing to coinvariants
recovers ordinary singular chains. Hence $T$ and $S$ have isomorphic integral homology.

The order $Q$ has the homology of the
[acyclic](../../higman-four-block-complex/acyclic.md) four-block complex, and
$K$ is [contractible](../../khalimsky-line/contractible.md), so $Q\times K$ is acyclic. The two open sets in the
[cover of the double](fundamental-group.md) therefore have zero homology in
positive degrees. Their intersection is $T$, so the Mayer–Vietoris
boundary map gives the asserted isomorphism. $\blacksquare$
