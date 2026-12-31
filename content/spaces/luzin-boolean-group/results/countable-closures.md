---
name: Closures of countable subsets
status: lean
lean: TopologyByExample.LuzinBoolean.countable_closure
order: 3
---
## Statement

The closure in $G$ of any countable subset is countable.

## Proof

A countable set of group elements uses only countably many rows in
their finite sums. Let $A$ be the set of row indices used and $H$ the
countable subgroup of all sums on $A$.

For $x\notin H$, write $x$ as a finite sum on a set $F$ and fix
$\alpha\in F\setminus A$. The [test](tests.md) on $A\cup F$ taking value
$1$ only at $\alpha$ gives a coordinate that vanishes on $H$ and equals
$1$ on $x$. Thus $H$ is closed in $G$ and contains the required
closure. $\blacksquare$
