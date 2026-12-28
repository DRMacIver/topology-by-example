---
property: countable-dense-homogeneous
value: false
when: [controlled, punctured]
status: lean
lean: TopologyByExample.VerticalBernstein.Managed.not_cdh
lean_proof: 'TopologyByExample.VerticalBernstein.Managed.not_cdh h_controlled h_punctured'
---
Take a countable base of nonempty open sets in $V$. In each, choose
a point of $Y$ whose first coordinate is different from the previous
choices. This works because any open box contains infinitely many
nonzero first coordinates and the [fibres are dense](../results/fibres.md).
The resulting countable set $E$ is dense in $Y$. Add two distinct
points of $Y$ over $1$ to obtain another countable dense set $D$.
Every homeomorphism of $Y$ [preserves equality of first
coordinates](../results/scaling.md), so none sends $D$ onto $E$. $\blacksquare$
