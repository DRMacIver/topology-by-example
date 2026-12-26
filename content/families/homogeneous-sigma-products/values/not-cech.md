---
property: cech-complete
value: false
when: [hausdorff]
status: lean
lean: TopologyByExample.HomogeneousSigma.not_cech
---
The $\Sigma$-product is dense in the Hausdorff power $X^A$, since
each finite restriction can be extended by the base tuple. If it
were Čech complete, it would be a
[$G_\delta$ there](../../../theorems/cech-complete-dense-hausdorff.md).
For any countable family of ambient open neighbourhoods of $b$,
choose a basic neighbourhood of $b$ inside each one. Change every
coordinate of $b$ outside the union of the finite sets of restricted
coordinates. The resulting tuple belongs to all the neighbourhoods
and has uncountable support. $\blacksquare$
