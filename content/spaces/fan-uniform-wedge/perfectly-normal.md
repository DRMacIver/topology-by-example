---
value: true
status: lean
lean: instance
---
## Proof

The quotient map $q$ from the disjoint union is closed since each
summand embeds as a closed subspace. Its domain is perfectly normal
by perfect normality of the [fan test tree](../fan-test-tree/perfectly-normal.md)
and the uniform tree, which is [paracompact](../uniform-bridge-tree/paracompact.md)
with a [σ-locally finite network](../uniform-bridge-tree/sigma-locally-finite-network.md)
and is Hausdorff.

For each open $U$ in the domain, the points whose entire fibres lie in
$U$ form an open set, the complement of $q[U^c]$. Applying this operation
to disjoint open neighbourhoods of the inverse images of two disjoint
closed sets gives disjoint open neighbourhoods downstairs. Applying it
to a sequence of open sets whose intersection is the inverse image of
a closed set gives open sets intersecting in that closed set. $\blacksquare$
