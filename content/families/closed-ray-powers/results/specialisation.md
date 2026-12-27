---
name: 'The coordinatewise specialisation order'
order: 2
status: lean
lean: TopologyByExample.RayPowers.specializes
---
## Statement

For $x,y\in X$ one has $x\in\overline{\{y\}}$ if and only if
$x_i\le y_i$ for every $i\in I$.

## Proof

*From the inequalities.* Every [basic neighbourhood](cylinders.md)
of $x$ then contains $y$.

*From specialisation.* The open neighbourhood requiring the single
coordinate $i$ to be at least $x_i$ must contain $y$. $\blacksquare$
