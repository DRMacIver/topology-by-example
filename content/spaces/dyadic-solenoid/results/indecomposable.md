---
name: Indecomposability
status: lean
lean: TopologyByExample.DyadicSolenoid.indecomposable
---
## Statement

The dyadic solenoid $\Sigma_2$ is indecomposable.

## Proof

Apply the [inverse-limit criterion](../../../theorems/indecomposable-inverse-limit-criterion.md)
to $q(z)=z^2$. Suppose connected sets $A,C$ cover the circle and $q(A)$
misses a point $a$. Choose a square root $u$ of $a$. The set $A$ avoids
both $u$ and $-u$, and the continuous function $z\mapsto\operatorname{Im}(z/u)$
never vanishes on $A$. Connectedness makes its sign constant there.
Thus $C$ contains the opposite closed semicircle, including its endpoints.
Every point of the circle has a square root in that closed semicircle,
so $q(C)$ is the whole circle. This verifies the criterion.
$\blacksquare$
