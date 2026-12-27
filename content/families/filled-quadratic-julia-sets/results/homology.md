---
name: 'No positive homology, even at Cremer parameters'
status: lean
lean: TopologyByExample.subsingleton_singularHomology_filledJuliaSet
order: 30
---
## Statement

For every $c\in\mathbb C$, every commutative ring $R$ and every $n\ge1$,
$$
 H_n(K_c;R)=0.
$$

## Proof

The filled Julia set is a [boundedness locus on an entire section](../../../theorems/unicritical-sections.md)
with $d=2$, $P(t)=c$ and $A(t)=t$. It therefore contains every Jordan
disc whose boundary it contains. The
[coning argument](../../../theorems/jordan-filling-homology.md)
applies, with no local connectedness assumption. In particular it
works for [Cremer parameters](../../../spaces/filled-quadratic-julia-cremer/index.md). $\blacksquare$
