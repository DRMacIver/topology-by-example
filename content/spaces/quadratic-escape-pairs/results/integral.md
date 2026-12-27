---
name: 'Vanishing above degree two over the integers'
status: lean
lean: TopologyByExample.QuadraticEscapePairs.higher_homology_int
order: 90
---
## Statement

For every $m\ge3$, $H_m(\mathcal E;\mathbb Z)=0$.

## Proof

Use [field coefficients](higher.md) in degree $m$ over the
rationals and degree $m+1$ over every prime field. The
[integer test](../../../theorems/homology-vanishing-field-test.md)
gives the assertion. $\blacksquare$
