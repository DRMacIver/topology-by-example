---
name: A divergent sequence with convergent selections in the tagged space
kind: general
concerns: {properties: [dieudonne-complete, cech-complete, corson-compact]}
status: lean
lean: TopologyByExample.Independence.Punctured.escaping_sequence
---
## Statement

In the [punctured tagged space](ccc-complex-tagged-inseparable.md)
of any ccc complex on an uncountable set there is a sequence
$(x_n)$ without a limit such that, whenever $U_n$ is a neighbourhood
of $x_n$, there is a convergent sequence $(y_n)$ with $y_n\in U_n$.
In particular this [precludes Dieudonné completeness](dieudonne-complete-convergent-selections.md).

## Proof

Choose a vertex $a$ with uncountably many neighbours $b$, meaning
that $\{a,b\}$ is a face. Such a vertex exists by
[avoidance](ccc-complex-avoidance.md) applied to empty forbidden lists
and a singleton outside the countable exceptional set.

Let $x_n$ have support $\{(a,n)\}$. The sequence escapes every
fixed coordinate neighbourhood, so it has no limit. Choose basic
cylinders about these points inside the $U_n$. Only countably many
first coordinates occur among all their restrictions. Choose a
neighbour $b\ne a$ outside that set. The point $y_n$ with support
$\{(a,n),(b,0)\}$ is in $U_n$, and the $y_n$ converge to the point
with support $\{(b,0)\}$. $\blacksquare$
