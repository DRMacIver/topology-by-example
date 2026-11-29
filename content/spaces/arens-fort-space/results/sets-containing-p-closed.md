---
name: Every set containing $p$ is closed
status: lean
lean: TopologyByExample.ArensFort.isClosed_of_basePoint_mem
order: 1
references:
  - {source: steen-seebach-2e, locator: "Example 26", note: "every neighbourhood of the special point is closed"}
---
## Statement

Every subset of $X$ that contains $p$ is closed.

## Proof

If $p \in A$, then $X \setminus A$ does not contain $p$, so it is open.
$\blacksquare$
