---
name: The surjection onto the interval is not injective
status: lean
lean: TopologyByExample.EventuallyConstantGraph.exists_ne
order: 10
---
## Statement

There are $u\ne v$ in $\Gamma$ with $f(u)=f(v)$.

## Proof

Otherwise $f$ is a continuous bijection from a compact space to a Hausdorff space, hence a homeomorphism. But $[0,1]$ is connected and $\Gamma$ is not. $\blacksquare$
