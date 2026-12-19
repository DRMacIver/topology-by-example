---
value: true
status: lean
lean: TopologyByExample.AcyclicProductGadgets.SPPOsc.fpp
---
The [suspended projective plane is rationally acyclic](../suspended-projective-plane/rationally-acyclic.md). By the Künneth formula the rational cohomology ring of $Y$ is therefore that of $\mathbb{CP}^2$, namely $\mathbb Q[u]/(u^3)$ with $u$ in degree two. A self-map taking $u$ to $du$ takes $u^2$ to $d^2u^2$, so its Lefschetz number is $1+d+d^2>0$. Hence every self-map of $Y$ has a fixed point. The [contractible oscillating cylinder](../oscillating-cylinder/contractible.md) also has this property by the Lefschetz theorem for [compact](../oscillating-cylinder/compact.md) [CW-complexes](../oscillating-cylinder/cw-complex.md). The [retraction argument for wedges](../../theorems/wedge-fixed-point-property.md) works at these chosen vertices. Given a continuous self-map, restrict it to a summand containing the image of the common vertex and retract onto that summand. A fixed point of this composite is fixed by the original map, since only the common vertex can be the image of a point outside the summand under the retraction. $\blacksquare$
