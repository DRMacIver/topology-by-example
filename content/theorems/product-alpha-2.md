---
name: 'The property $\alpha_2$ in products'
kind: transfer
operator: product
rule: iff-all
property: alpha-2
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.Alpha.two_prod
status: lean
lean: TopologyByExample.Alpha.two_prod_iff
---
## Statement

If $X$ and $Y$ have [$\alpha_2$](../properties/alpha-2.md), so does
$X\times Y$. For a nonempty product the converse holds.

## Proof

Let the countably infinite sets $S_n$ converge to $(x,y)$. First
choose infinite $T_n\subseteq S_n$ so that for every neighbourhood
$U$ of $x$ only finitely many points of $\bigcup_n T_n$ have first
coordinate outside $U$.

Write $p$ for the first projection. If $p[S_n]$ is finite, keep the
points of $S_n$ whose first coordinate belongs to every neighbourhood
of $x$. Only finitely many points are lost, since each of the finitely
many excluded coordinates can be avoided by a neighbourhood of $x$.

In each remaining $S_n$ choose an infinite subset so that all chosen
first coordinates are distinct, even across sets. This is possible by
visiting each of these indices infinitely often and avoiding the finitely
many previous choices at each step. Apply $\alpha_2$ in $X$ to the
projected subsets, repeating them if there are only finitely many and
omitting this step if there are none. Retain the points projecting into
the resulting set. Each $T_n$ is infinite, and distinctness gives the
required finiteness outside $U$.

Apply the same argument to $T_n$ and the second projection. The union
of the resulting subsets converges to $(x,y)$, since basic
neighbourhoods are products and we have only discarded points.
It meets each $S_n$ infinitely.

If the product is nonempty each factor embeds by fixing a point in the
other. The witness to $\alpha_2$ lies in the union of the given sets,
so the property passes to these copies. $\blacksquare$
