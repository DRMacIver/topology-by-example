---
name: Continuous idempotent operations of arbitrary arity
status: lean
lean: TopologyByExample.PseudoArcConstruction.operation_eq_coordinate
---
## Statement

For any set $I$, a continuous operation $F:P^I\to P$ on the pseudo-arc
satisfying $F((x)_{i\in I})=x$ for every $x\in P$ is a projection.

## Proof

Choose $p\in P$. The [binary theorem](idempotent-operations.md)
and the [identity axis lemma](../../../theorems/identity-axis-for-continuous-operations.md)
supply an $i$ such that $F$ is the identity along the $i$th axis
through the constant vector $p$. Write $t[i:=x]$ for $t$ with its
$i$th coordinate replaced by $x$. The maps $x\mapsto F(t[i:=x])$
form a [compact connected family through the identity](compact-identity-deformations.md),
with parameter $t\in P^I$. They are all the identity. Set $x=t_i$.
$\blacksquare$
