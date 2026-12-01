---
name: An open countably metacompact part with countably compact complement
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_open_of_countablyCompact_compl
concerns:
  properties: [countably-metacompact, countably-compact]
---
## Statement

If $O$ is an open countably metacompact subspace of $X$ and $X\setminus O$
is countably compact, then $X$ is countably metacompact.

## Proof

Given a countable open cover of $X$, finitely many members cover
$X\setminus O$. Restrict the cover to $O$ and take a point-finite open
refinement there. Since $O$ is open, its refinement members are open in $X$.
Adjoin the finitely many chosen original cover members. This covers $X$,
refines the original cover, and remains point finite: points outside $O$
belong only to the finite family, and points inside $O$ gain at most finitely
many members. $\blacksquare$
