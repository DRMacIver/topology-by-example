---
name: 'Directed sets of constant functions'
order: 25
status: lean
lean: TopologyByExample.RayPowers.well_founded_of_d
---
## Statement

If $X$ is a [$d$-space](../../../properties/d-space.md), then every
nonempty subset of $A$ has a greatest element.

## Proof

For nonempty $B\subseteq A$ take the constant functions with values
in $B$. They form a chain, hence a directed set, in the
[specialisation order](specialisation.md). Their supremum $x$ in that
order lies in their closure. For any $i\in I$, the open set defined by
$y_i\ge x_i$ must contain one of these constants. Thus $x_i$ is both
an upper bound of $B$ and an element of $B$. $\blacksquare$
