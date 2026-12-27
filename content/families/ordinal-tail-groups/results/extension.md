---
name: 'Extension of continuous functions'
order: 9
status: lean
lean: TopologyByExample.OrdinalTail.extension_profile
---
## Statement

In the [Lindelöf extension](ambient.md) $E$, the subgroup $G$
is $C$-embedded if and only if $\operatorname{cf} I\ne\aleph_1$.
When this holds, every continuous function on $G$ with values
in any first countable $T_1$ space extends continuously over $E$.

## Proof

*From the cofinality condition to extension.* For any such target
the argument of [real factorisation](factor.md) applies. Local
constancy, a Lindelöf cover and, when needed, [clipping](clipping.md)
give a countable test controlling the function. On each open
pattern class in $E$ use the value on its intersection with $G$,
or the value at zero if this intersection is empty.

*From extension to the cofinality condition.* For
$\operatorname{cf} I=\aleph_1$ the two-valued function in the
[factorisation argument](factor.md) depends on no single
countable test. Any continuous real-valued extension to $E$
would be locally constant there, hence controlled by one
countable test by Lindelöfness. $\blacksquare$
