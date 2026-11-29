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
[open and closed in $\mathbb{S}$](half-open-intervals-clopen.md), and it contains
$x$ but not $y$. If $C$ were connected, then, since it meets $[x, y)$, it would lie
in $[x, y)$, by the theorem that
[a preconnected set meeting a clopen set lies in it](../../../theorems/preconnected-subset-clopen.md);
but $y \in C$. So $C$ is not connected. $\blacksquare$
