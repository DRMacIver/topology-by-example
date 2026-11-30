---
name: Every closed set other than the whole space is discrete
status: lean
lean: TopologyByExample.ClosedExtension.discreteTopology_of_isClosed
order: 1
references:
  - {source: steen-seebach-2e, locator: "Examples 8-10, item 2, p. 44"}
---
## Statement

In the particular point topology on $X \cup \{p\}$, every closed set $F$ other
than the whole space is discrete as a subspace.

## Proof

If $p \in F$, the complement of $F$ is an open set not containing $p$, so it is
empty, and $F$ is the whole space. So $p \notin F$ and $F \subseteq X$. For
$x \in F$, the set $\{x, p\}$ is open and meets $F$ in $\{x\}$. So every point
of $F$ is open in $F$. $\blacksquare$
