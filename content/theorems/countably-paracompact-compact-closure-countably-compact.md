---
name: Closures of compact sets in countably paracompact spaces
kind: general
concerns:
  properties: [countably-paracompact, countably-compact, compact]
status: lean
lean: TopologyByExample.CountablyParacompactSpace.countablyCompact_closure
---
## Statement

In a [countably paracompact](../properties/countably-paracompact.md)
space $X$, the closure of each compact set $K$ is
[countably compact](../properties/countably-compact.md).

## Proof

To a countable cover of $\overline K$ by ambient open sets add
$X\setminus\overline K$. Take a locally finite open refinement
covering $X$. Only finitely many members of this refinement meet $K$,
since finitely many neighbourhoods witnessing local finiteness cover
$K$. These members cover $\overline K$, as every open set meeting
$\overline K$ meets $K$. Each is contained in a member of the original
cover, giving the desired finite subcover. $\blacksquare$
