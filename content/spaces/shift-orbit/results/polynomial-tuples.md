---
name: 'All normalized polynomial coordinates are simultaneously dense'
order: 1
status: lean
lean: TopologyByExample.ShiftOrbit.dense_natural_values
---
## Statement

Let $\mathcal P$ consist of the nonzero integer polynomials with
zero constant term. The starting point required in the definition
exists. In the resulting topology on $X=\mathbb Z$ the set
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
