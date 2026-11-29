---
name: The line is totally disconnected
status: lean
lean: TopologyByExample.SorgenfreyLine.instTotallyDisconnectedSpace
order: 3
references:
  - {source: steen-seebach-2e, locator: "Example 51"}
---
## Statement

Every connected subset of $\mathbb{S}$ has at most one point. (The empty set
counts as connected.)

## Proof

Let $C \subseteq \mathbb{S}$ contain two points $x < y$. The interval $[x, y)$ is
[open and closed in $\mathbb{S}$](half-open-intervals-clopen.md). So
$C \cap [x, y)$ and $C \setminus [x, y)$ are disjoint sets, both open in $C$,
whose union is $C$. The first contains $x$ and the second contains $y$, so both
are nonempty, and $C$ is not connected. $\blacksquare$
