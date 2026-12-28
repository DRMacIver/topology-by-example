---
property: completely-normal
when: [large-sample]
value: false
status: lean
lean: TopologyByExample.IsolatedTwins.Data.not_completely_normal
lean_proof: 'TopologyByExample.IsolatedTwins.Data.not_completely_normal D h_large_sample'
---
If $K$ were completely normal then its given separable subspace
would be [completely normal](../../../theorems/subspace-completely-normal.md)
as well. Applying
[Jones’s inequality](../../../theorems/jones-lemma-completely-normal-separable.md)
to the discrete set of size $\mathfrak c$ there would give
$2^{\mathfrak c}\leq\mathfrak c$. $\blacksquare$
