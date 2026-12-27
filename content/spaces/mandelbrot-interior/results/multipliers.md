---
name: 'Boundary coordinates by return multipliers'
status: lean
lean: TopologyByExample.MandelbrotInterior.exists_homeomorph_multiplier
order: 10
---
## Statement

For every component $V$ of $U$ there are an integer $p\ge1$ and a
homeomorphism $e:S^1\to\partial V$ such that, at $c=e(\mu)$, some point
$z$ satisfies $f_c^p(z)=z$ and $(f_c^p)'(z)=\mu$.

## Proof

By the [multiplier chart theorem](attraction.md) there is a holomorphic
bijection from the open unit disc onto $V$ giving the parameter at which
the attracting cycle of period $p$ has the prescribed multiplier.
Since $V$ is a [Jordan domain](jordan.md), this map
[extends homeomorphically](../../../theorems/conformal-jordan-extension.md)
to the closures.

Take a sequence of interior multipliers tending to $\mu$ and choose one
point on the corresponding cycle each time. All these points have modulus
at most two, by the escape estimate for parameters in $M$. A convergent
subsequence gives the required $z$ by continuity of the iterate and its
derivative. Its least period may divide $p$ properly. $\blacksquare$
