---
name: 'Hereditary realcompactness from a coarser metric topology'
kind: implication
hypotheses: [submetrizable, below-measurable, tychonoff-space]
conclusion: hereditarily-realcompact
status: lean
lean: TopologyByExample.PiReal4.submetric_real
cross_ids:
  pi-base: [T000742]
---
## Statement

Every submetrizable Tychonoff space of cardinality below every
measurable cardinal is hereditarily realcompact.

## Proof

All three hypotheses pass to subspaces, so it suffices to prove
realcompactness. The coarser metric topology is realcompact by the
cardinality bound. Suppose an ultrafilter $F$ gives limits to all
continuous real functions. It therefore converges to some $x$ in the
coarser metric topology.

If an open neighbourhood $U$ of $x$ in the original topology fails
to belong to $F$, choose a continuous $h:X\to[0,1]$ with $h(x)=1$
and $h=0$ off $U$. Then $d(-,x)+h$ is positive everywhere but tends
to zero along $F$. Its reciprocal cannot have a real limit, a
contradiction. Thus $F$ converges in the original topology. This
proves that the evaluation embedding has closed image, since every
point of its closure is the limit of an ultrafilter on the image.
$\blacksquare$
