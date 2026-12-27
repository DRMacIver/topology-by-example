---
property: closed-discrete-continuum
value: true
when: [continuum]
status: lean
lean: TopologyByExample.PowerRows.closed_discrete
lean_proof: "TopologyByExample.PowerRows.closed_discrete m A h_continuum"
---
The factor $X_M$ is Hausdorff and
[fails countable compactness](../results/noncompact.md), so it
[contains a closed copy of discrete $\mathbb N$](../../../theorems/non-countably-compact-t1-closed-discrete-naturals.md).
Taking products and indexing the factors by $[0,1]$ gives a closed
copy of $\mathbb N^{[0,1]}$. The
[closed discrete set of distance codes](../../../spaces/naturals-continuum-power/closed-discrete-continuum.md)
in that copy remains closed and discrete in the whole product. $\blacksquare$
