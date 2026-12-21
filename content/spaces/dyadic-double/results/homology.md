---
name: The degree shift in the dyadic double
status: lean
lean: TopologyByExample.DyadicDouble.shifted
order: 2
---
## Statement

For $n\ge 1$, $H_{n+1}(D;\mathbb Z)$ is isomorphic to
$H_n(T;\mathbb Z)$, where $T$ is the
[two-sided tower of circles](../../circle-tower/index.md).

## Proof

Both $X$ and $Y$ have the same [contractible cover](../aspherical.md).
Thus $X$ has fundamental group $H$ and $Y$ has fundamental group $B$.
The integral homology of a path connected aspherical space depends
only on its fundamental group. Indeed, marking each simplex by a
path class from the basepoint to its first vertex gives a
[free resolution](../../../theorems/aspherical-marked-resolution.md)
of the trivial module over the group ring. The comparison theorem
gives an equivariant chain homotopy equivalence between any two
such resolutions. Passing to coinvariants preserves this equivalence
and recovers ordinary singular chains.

Compare $X$ with the
[aspherical four-block complex](../../higman-four-block-complex/index.md)
and $Y$ with the [aspherical tower](../../circle-tower/aspherical.md).
The former complex is [acyclic](../../higman-four-block-complex/acyclic.md).
Consequently both open sets in the
[cover of the double](fundamental-group.md) have zero homology
in positive degrees. Their intersection is $Y$, so the Mayer–Vietoris
boundary map gives the asserted isomorphism. $\blacksquare$
