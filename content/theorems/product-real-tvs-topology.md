---
name: Products of spaces with real TVS topologies have real TVS topologies
kind: transfer
operator: product
rule: all-implies
property: real-tvs-topology
status: lean
lean: TopologyByExample.vector_prod
---
## Statement

If $X$ and $Y$ have real TVS topologies, so does $X\times Y$.

## Proof

Use the coordinatewise vector space operations. They are continuous since
their composites with the two projections are continuous. $\blacksquare$
