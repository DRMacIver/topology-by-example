---
name: The deleted integer presentation
status: lean
lean: TopologyByExample.DeletedIntegerContinuum.presentationHomeomorph
order: 1
---
## Statement

The space is homeomorphic to $\mathbb{R}\setminus\mathbb{Z}$ with the topology whose open sets are unions of the intervals $(n,n+1)$ for integers $n$.

## Proof

The map sending $x$ to $(\lfloor x\rfloor,x-\lfloor x\rfloor)$ identifies this presentation with the product of the discrete integers and the indiscrete interval $(0,1)$, as proved in the [interval decomposition](../../odd-even/results/deleted-integer.md). A bijection between $\mathbb{Z}$ and $\mathbb{N}$ is a homeomorphism for their discrete topologies. A bijection between $(0,1)$ and $\mathbb{R}$ is a homeomorphism for their indiscrete topologies. Take the product of these two homeomorphisms. $\blacksquare$
