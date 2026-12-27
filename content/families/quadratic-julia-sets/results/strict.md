---
name: 'Strict preperiodicity gives a dendrite'
status: lean
lean: TopologyByExample.dendriteSpace_juliaSet_of_misiurewicz
order: 14
when: [strictly-preperiodic]
---
## Statement

If the orbit of $0$ is finite and never returns to $0$, then $J_c$
is a dendrite.

## Proof

The [finite orbit argument](finite.md) gives both local connectedness
and uniform shrinking of connected preimages of sufficiently small balls
centred in $K_c$. If $K_c$ contained an open disc, all iterates would be
uniformly bounded there, hence equicontinuous on a smaller disc by Cauchy's
estimates. A fixed nondegenerate disc about its centre would therefore map
under every iterate into a ball of the required radius about the image of
the centre. This contradicts shrinking. Apply the [dendrite test](dendrite.md). $\blacksquare$
