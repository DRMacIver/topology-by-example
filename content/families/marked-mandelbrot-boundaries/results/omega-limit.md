---
name: 'Accumulation on the whole Julia set'
status: lean
lean: TopologyByExample.residual_omegaLimit_quadraticSection
order: 11
---
## Statement

For a residual set of $c\in\partial M_z$, the set of subsequential
limits of $f_c^n(z)$ as $n\to\infty$ is $J_c$.

## Proof

By [density](dense-orbit.md) and the [tail argument](recurrence.md),
every tail has closure $J_c$ for a residual set of parameters.
Intersect the tail closures. $\blacksquare$
