---
name: 'The tuples of values of all nonzero integer polynomials without constant term are dense'
order: 1
status: lean
lean: TopologyByExample.ShiftOrbit.polynomial_tuples
---
## Statement

Let $\mathcal P$ consist of the nonzero integer polynomials with
zero constant term, and let $S=\mathbb N^{\mathbb Z}$ with the shifts
$(T_kx)(j)=x(j+k)$. There is a point $x\in S$ with all shifts distinct
such that
$$
\{(T_{P(n)}x)_{P\in\mathcal P}:n=0,1,2,\ldots\}
$$
is dense in $S^{\mathcal P}$. In the space $X$, whose underlying set is
$\mathbb Z$, the set
$$
\{(P(n))_{P\in\mathcal P}:n=0,1,2,\ldots\}
$$
is dense in $X^{\mathcal P}$.

## Proof

There are only countably many integer polynomials. Each
$P\in\mathcal P$ has finite fibres, since each $P-a$ is a nonzero
polynomial. For distinct $P,Q\in\mathcal P$ the difference $P-Q$
is again nonconstant, so it too has finite fibres.

Apply the [simultaneous shift theorem](../../../theorems/prescribing-shift-orbits.md)
to these functions on the natural numbers and the additive group
of integers. It supplies the free orbit satisfying the ordinary
density condition, and density persists in the power of its
clopen lift. $\blacksquare$
