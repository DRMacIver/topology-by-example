---
name: Products of Scott spaces with a core-compact factor
kind: transfer
operator: product
clauses:
  - [~arg1.scott, ~arg2.scott, ~arg1.core-compact, result.scott]
  - [~arg1.scott, ~arg2.scott, ~arg2.core-compact, result.scott]
status: lean
lean: TopologyByExample.scott_prod_of_coreCompact_left
lean_proof: "⟨fun h k l ↦ @TopologyByExample.scott_prod_of_coreCompact_left X Y _ _ h k l, fun h k l ↦ @TopologyByExample.scott_prod_of_coreCompact_right X Y _ _ h k l⟩"
---
## Statement

If both $X$ and $Y$ have the [Scott topology](../properties/scott.md)
and at least one is [core-compact](../properties/core-compact.md),
their [product](../operators/product.md) has the Scott topology.

## Proof

Every product-open set is Scott open. Indeed the specialisation
preorder is coordinatewise and any existing supremum projects to
suprema in both factors. To see the latter, replace either coordinate
of the supremum by an upper bound of the corresponding projection.
The result is still an upper bound. Thus if a basic rectangle contains
the supremum of a nonempty directed set, directedness combines witnesses
in the two projections into a single point in the rectangle.

Conversely suppose $X$ is core-compact and $W$ is Scott open in the
product order. Write $A_y=\{a:(a,y)\in W\}$. Every section in either
variable is Scott open, hence open, since fixing a coordinate preserves
the order and all existing nonempty directed suprema.

For open $V\subseteq X$, the set $B_V=\{y:V\ll A_y\}$ is open in $Y$.
Indeed, it is upper by monotonicity. Let a nonempty directed set $D$
have supremum $s\in B_V$. By interpolation choose $V\ll H\ll A_s$.
The sets $A_d$ for $d\in D$ cover $A_s$ by Scott openness of the
sections in the other variable. Some finite subfamily covers $H$,
so directedness gives $d\in D$ with $H\subseteq A_d$.
Then $V\ll A_d$ and $d\in B_V$, proving Scott openness.

For $(x,y)\in W$ choose an open neighbourhood $V$ of $x$ with
$V\ll A_y$. Now $V\times B_V$ is an open neighbourhood of $(x,y)$
inside $W$. Interchanging factors gives the other case. $\blacksquare$
