---
value: false
status: lean
lean: TopologyByExample.BranchHedgehog.not_k_menger
---
## Proof

For each $i\in\mathbb N$ take the row of tips indexed by
the nonempty finite prefixes of the constant branch $h_i$
with digit $i$. No row lies in a compact set. The open set
$\{q_{h_i}<1\}$ contains the root and misses the row.
Together with all punctured arms it covers the space, and
each punctured arm contains at most one point of the row.

Enumerate the entire array as one sequence. The
[selection theorem for compact traces](../../theorems/compact-traces-select-k-menger.md)
would allow us to pick one tip from each row so that the
chosen tips lie in no compact set. But every such choice
converges to the root. Each arm coordinate and each branch
coordinate is nonzero on at most one row, determined by the
first digit. Thus the selected points together with their
limit form a compact set. $\blacksquare$
