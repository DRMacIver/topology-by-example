---
value: true
status: lean
lean: TopologyByExample.ClopenRefinement.nodec
lean_proof: TopologyByExample.ClopenRefinement.nodec TopologyByExample.OmegaOne
---
Suppose $A$ is nowhere dense and $x\in\overline A\setminus A$. Both $A$
and $\{x\}$ are nowhere dense since their closures lie in $\overline A$.
They are disjoint, so there is a [clopen set](results/separators.md)
containing $A$ and missing $x$. Closedness forces it to contain
$\overline A$, a contradiction. $\blacksquare$

Consequently every nowhere dense set is
[discrete](../../theorems/nodec-iff-nowhere-dense-discrete.md).
