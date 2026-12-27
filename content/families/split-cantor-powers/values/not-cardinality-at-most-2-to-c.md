---
property: cardinality-at-most-2-to-c
value: false
when: [large]
status: lean
lean: TopologyByExample.SplitPower.SplitSet.large_size
lean_proof: 'TopologyByExample.SplitPower.SplitSet.large_size A I h_large'
---
By the [size calculation](../results/size.md) the power has
$2^{|I|}>|I|\geq 2^{\mathfrak c}$ points. $\blacksquare$
