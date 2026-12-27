---
name: The homology of the two summands
status: lean
lean: TopologyByExample.CWZeroExtension.positiveHomology
order: 2
---
## Statement

For every commutative ring $R$ and every $n>0$ there is an isomorphism
$$
H_n(Z;R)\cong H_n(X;R)\oplus H_n(Y;R).
$$

## Proof

The [deformation retraction and vertex neighbourhoods](fundamental-group.md)
reduce the calculation to the
[positive homology of a wedge](../../../theorems/wedge-positive-homology-sum.md).
$\blacksquare$
