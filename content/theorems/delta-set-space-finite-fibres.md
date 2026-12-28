---
name: 'Finite-to-one continuous maps into $\Delta$-spaces'
kind: general
concerns: {properties: [delta-set-space]}
status: lean
lean: TopologyByExample.DeltaSetSpace.of_finite_fibres
---
## Statement

If there is a finite-to-one continuous map $p\colon X\to Y$ and $Y$
is a [$\Delta$-space](../properties/delta-set-space.md), then $X$
is a $\Delta$-space.

## Proof

Given $u\colon X\to\mathbb N$, choose $v(y)$ bounding $u$ on the
finite fibre over $y$, using zero on empty fibres.
Choose a [majorant](delta-set-space-majorants.md) $g$ of $v$ with
closed sublevel sets. Then $g\circ p$ majorises $u$ and has closed
sublevel sets by continuity of $p$. $\blacksquare$
