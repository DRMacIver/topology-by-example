---
name: 'Countably many paths miss a dense set'
status: lean
lean: TopologyByExample.dense_avoid_paths_juliaSet
order: 25
---
## Statement

If $J_c$ is not locally connected, the complement of the union of the images
of any countable family of continuous maps $[0,1]\to J_c$ is dense in $J_c$.

## Proof

Each path image is compact and locally connected by the Hahn–Mazurkiewicz
theorem. It has [empty relative interior](patches.md), hence is nowhere
dense. Apply the Baire category theorem to the [compact](../values/compact.md)
metric space $J_c$. $\blacksquare$
