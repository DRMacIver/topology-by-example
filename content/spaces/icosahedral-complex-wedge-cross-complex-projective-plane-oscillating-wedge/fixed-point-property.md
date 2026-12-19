---
value: true
status: lean
lean: TopologyByExample.AcyclicProductGadgets.WPOsc.fpp
---
The [acyclic](../wedge-two-acyclic-icosahedral-complexes/acyclic.md) wedge $B$ has the rational homology of a point. By the Künneth formula, projection from $Y$ to $\mathbb{CP}^2$ induces an isomorphism of rational cohomology rings. Thus $H^*(Y;\mathbb{Q}) = \mathbb{Q}[u]/(u^3)$, where $u$ has degree two. Indeed, in the projective plane the class dual to a line squares to the class dual to a point, since two distinct lines meet transversely in one point.

If a self-map of $Y$ sends $u$ to $du$ in cohomology, it sends $u^2$ to $d^2u^2$. Its Lefschetz number is $1+d+d^2>0$, so it has a fixed point by the Lefschetz fixed-point theorem for finite CW-complexes.

The [oscillating cylinder](../oscillating-cylinder/index.md) also has the fixed-point property. It is [contractible](../oscillating-cylinder/contractible.md), hence [rationally acyclic](../../theorems/contractible-implies-rationally-acyclic.md), and [rationally acyclic compact CW-complexes have the fixed-point property](../../theorems/cw-compact-rationally-acyclic-implies-fixed-point-property.md). The retraction argument in the [closed-point wedge theorem](../../theorems/wedge-fixed-point-property.md) applies at the chosen vertices. If a self-map moves the common vertex, restrict to the summand containing its image and retract onto that summand. The resulting map has a fixed point $x$ distinct from the vertex. Since only $x$ retracts to $x$, the original map fixes $x$. $\blacksquare$
