---
value: false
status: lean
lean: TopologyByExample.ApexRows.not_pointwiseCountableType
---
## Proof

Suppose a compact set $K$ containing $p$ has a countable neighbourhood
base $(V_n)$. For each $n$ the set $V_n$ contains all the isolated
points outside finitely many rows. Outside the countable union of
these exceptional families, each isolated point belongs to every $V_n$
and hence to $K$. Indeed, if such a point lay outside $K$, its open
complement would contain some $V_n$.

The set $K$ is closed by [Hausdorffness](totally-separated.md).
It therefore contains all but countably many row limits. Yet every
compact set contains [only finitely many](compact-bounded.md).
$\blacksquare$
