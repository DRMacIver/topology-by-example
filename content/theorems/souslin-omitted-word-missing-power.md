---
name: The power of a sum of binary projections indexed by its summands is not Lindelöf
kind: general
concerns: {properties: [lindelof-square, omega-lindelof]}
status: lean
lean: TopologyByExample.ProjectivePowers.Family.negative
---
## Statement

For a [sum of binary projections](diamond-souslin-omitted-word.md)
$X_I$ with $I$ finite, the power $X_I^I$ is not [Lindelöf](../properties/lindelof.md).

## Proof

For each $\xi<\omega_1$ take the set of tuples whose binary
codes all have a zero at $\xi$. This set is open since $I$
is finite.

These sets cover. Given a tuple, take a name $v$ of height
strictly above every entry. At some later coordinate all the
markers are projections of $v$. They miss every tuple entry
because their heights are too large, so all bits are zero.

Conversely, given countably many indices, take one row higher
than all of them. Use the projection of this row onto each
summand as the corresponding tuple entry. At every tested index
only original letters occur. The projected words omit the
all-zero word, so the resulting tuple is missed. $\blacksquare$
