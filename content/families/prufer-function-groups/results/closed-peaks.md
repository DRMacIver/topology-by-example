---
name: 'Closed discrete families from compact sets of centres'
order: 9
status: lean
lean: TopologyByExample.PrueferFunction.peak_family
---
## Statement

For each compact set $K\subseteq A$ there is a closed discrete
subset of $G_A$ of cardinality $|K|$.

## Proof

Use the [peak functions](peaks.md) $p_a$ for $a\in K$.
Restricting to the upper half-plane $H$ gives a continuous injection
$r:G_A\to\mathbb R^H$. Indeed $H$ is dense in $P_A$, since each
boundary point is approached by the ray of its slope.

The map $a\mapsto r(p_a)$ is continuous on $K$, as the formula
at any fixed point of $H$ is continuous in $a$. Its image is
compact and hence closed in $\mathbb R^H$. By injectivity the inverse
image under $r$ of this closed set is exactly the chosen family.
$\blacksquare$
