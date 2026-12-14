---
value: false
status: lean
lean: TopologyByExample.RigidCW.Data.not_firstCountable
lean_proof: "TopologyByExample.NonseparableRigidCW.cellData.not_firstCountable"
---
For a point $p$, call the set of points lying above one of the cells attached at $p$ (the open
cell together with all the cells built on it at higher levels) a *branch* at $p$. A branch does
not contain $p$, is not closed (its preimage under the characteristic map of its bottom cell is the
open ball), and becomes closed when $p$ is adjoined. So $p$ lies in the closure of every branch.

The image of a characteristic map is an open cell together with its attaching point. If the open
cell lies in a branch at $p$, its attaching point is $p$ or lies in the same branch; otherwise the
image meets no branch at $p$. So each such image meets at most one branch at $p$.

Suppose $p$ had a countable neighbourhood base; then it has a decreasing one,
$V_0 \supseteq V_1 \supseteq \cdots$. There are uncountably many branches at $p$; choose distinct
branches $B_0, B_1, \ldots$ and points $x_n \in V_n \cap B_n$. The set $\{x_n : n \in \mathbb{N}\}$
meets the image of each characteristic map in at most one point, so its preimage under each
characteristic map is closed, and the set is closed. Its complement is then a neighbourhood of $p$
containing no $V_n$, a contradiction. $\blacksquare$
