---
name: 'No positive homology at any mark'
status: lean
lean: TopologyByExample.subsingleton_singularHomology_markedMandelbrotSet
order: 24
---
## Statement

For every $z\in\mathbb C$, every $n\ge1$ and every commutative ring $R$,
$$
 H_n(M_z;R)=0.
$$

## Proof

Here $M_z$ is the preimage of the
[filled Julia graph](../../../spaces/filled-quadratic-julia-graph/index.md)
under $c\mapsto(c,z)$. The
[entire section theorem](../../filled-quadratic-julia-sets/results/entire.md)
shows that all Jordan curves are filled. Now apply the
[singular chain argument](../../../theorems/jordan-filling-homology.md)
separately in the path components. $\blacksquare$
