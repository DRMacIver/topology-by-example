---
value: false
status: lean
lean: TopologyByExample.CofiniteTree.not_frechet
---
The root is in the closure of the set of all its grandchildren. If a
sequence of grandchildren converged to the root, the sequence together
with the root would be compact. Hence [only finitely many parents
occur](coherent.md) among the grandchildren in the sequence.

Delete these parents and all their immediate children. The remaining
set is open, since each block whose parent was deleted in the first
step has disappeared entirely and each other block has lost at most
finitely many points. This leaves a neighbourhood of the root missing
the whole sequence. $\blacksquare$
