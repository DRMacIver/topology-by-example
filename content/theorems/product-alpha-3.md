---
name: 'The property $\alpha_3$ in products'
kind: transfer
operator: product
rule: iff-all
property: alpha-3
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.Alpha.three_prod
status: lean
lean: TopologyByExample.Alpha.three_prod_iff
---
## Statement

If $X$ and $Y$ have [$\alpha_3$](../properties/alpha-3.md), so does
$X\times Y$. For a nonempty product the converse holds.

## Proof

Suppose the countably infinite sets $S_n$ converge to $(x,y)$. We
first find an infinite set of indices $I$ and infinite subsets
$T_n\subseteq S_n$ for $n\in I$ such that all but finitely many
points of $\bigcup_{n\in I}T_n$ lie over each neighbourhood of $x$.

If infinitely many sets have finite first projection, use these indices.
In each set keep the points whose first coordinate belongs to every
neighbourhood of $x$. Each excluded coordinate occurs only finitely
often in that set, so the retained subset is infinite.

Otherwise discard the finitely many sets with finite first projection.
Choose infinite subsets with all first coordinates distinct across
the whole family, visiting each index infinitely often and choosing a
fresh coordinate each time. Apply $\alpha_3$ to their first projections.
Keep the points projecting into the resulting convergent set and
retain the infinitely many indices where infinitely many points remain.
Distinctness gives the desired finiteness outside each neighbourhood.

Repeat this argument for the second coordinate on the retained family.
The union now converges to $(x,y)$, since it has only finitely many
points outside each basic neighbourhood. It still meets infinitely many
of the original sets in infinite sets.

Conversely, in a nonempty product each factor is a subspace. A witness
to $\alpha_3$ stays inside the union of the given sets, so it works
in the subspace too. $\blacksquare$
