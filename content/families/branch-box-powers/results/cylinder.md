---
name: 'A bound on a dense set in a cylinder'
order: 4
status: lean
lean: TopologyByExample.BranchBox.decide_bound
---
## Statement

Given any function $q:B\to\mathbb N$, every nonempty cylinder
in Baire space contains a cylinder of some length $i$ on
which $\{y:q(y)\le i\}$ is dense.

## Proof

The closures of the sets $\{y:q(y)\le n\}$ cover $B$.
By the Baire category theorem, some such closure contains a
nonempty open subset of the given cylinder. Choose a smaller
cylinder inside it, of length $i\ge n$. The required set
contains $\{y:q(y)\le n\}$, which meets every nonempty
relatively open subset of the smaller cylinder since the
cylinder is open. $\blacksquare$
