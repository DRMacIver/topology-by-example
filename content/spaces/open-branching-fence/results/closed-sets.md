---
name: Every nonempty closed set is uncountable
order: 1
status: lean
lean: TopologyByExample.BranchingFence.OpenFence.only_empty
---
## Statement

The empty set is the only countable closed subset.

## Proof

If a closed set contains $v_{n,w}$, it contains $v_{n,rw}$ for each
real number $r$, where $rw$ means that $r$ is prepended to $w$.
Indeed every neighbourhood of $v_{n,rw}$ contains $v_{n,w}$.
A closed set containing $e_n$ also contains $v_{n,w}$ for every $w$.
Either way a nonempty closed set contains uncountably many vertices.
$\blacksquare$
