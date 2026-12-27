---
name: 'Countably infinite rank in degrees one and two'
status: lean
lean: TopologyByExample.QuadraticEscapePairs.rank_homology
order: 70
---
## Statement

If $R$ is a nonzero countable commutative ring, then
$$
\operatorname{rank}_R H_1(\mathcal E;R)
=\operatorname{rank}_R H_2(\mathcal E;R)=\aleph_0.
$$

## Proof

Take the orientation classes of the circle and the torus with
coefficients in $R$. They freely generate $H_1(S^1;R)$ and
$H_2(S^1\times S^1;R)$ respectively.

In degree one take the [loops with prescribed windings](windings.md).
Mapping by $w_n$ to the circle reads the $n$th class and kills
all the others.

In degree two use $(w_n,u_n)$, with $u_n$ the [chord direction](chords.md).
Varying $p=(2\xi-1)^{-1}$ and the direction independently gives a
torus on which this map is the identity in the coordinates $(\xi,u)$.
At any other time the [first coordinate lies in a semicircle](independence.md),
so the map factors up to homotopy through a circle and kills the
two-dimensional class. Applying the coordinate maps to a finite
relation therefore forces all coefficients to vanish in either degree.

The space is open in Euclidean space, hence locally contractible
and hereditarily Lindelöf. Its [homology is countable](../../../theorems/countable-singular-homology-local-contractions.md),
giving the reverse rank bound. $\blacksquare$
