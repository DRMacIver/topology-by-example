---
name: 'Rothberger selection in every subspace'
order: 1
status: lean
lean: TopologyByExample.NodecOrbit.hereditary_rothberger
---
## Statement

Every subspace of $X$ is Rothberger.

## Proof

The ordinary labels of any nowhere dense set are nowhere dense in
Baire space by the proof of the
[translated refinement theorem](../../../theorems/translated-nodec-traces.md).
They are countable by the Luzin condition. Now the
[subspace theorem](../../../theorems/nodec-subspace-selections.md)
applies since $X$ is nodec and has countable π-weight. $\blacksquare$
