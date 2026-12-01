---
name: An open metacompact part with compact complement
kind: general
status: lean
lean: TopologyByExample.metacompactSpace_of_open_of_compact_compl
concerns:
  properties: [metacompact, compact]
---
## Statement

If $O$ is an open metacompact subspace of $X$ and $X\setminus O$
is compact, then $X$ is metacompact.

## Proof

Given an open cover of $X$, finitely many members cover
$X\setminus O$. Restrict the cover to $O$ and take a point-finite open
refinement there. Since $O$ is open, its refinement members are open in $X$.
Adjoin the finitely many chosen original cover members. This covers $X$,
refines the original cover, and remains point finite: points outside $O$
belong only to the finite family, and points inside $O$ gain at most finitely
many members. $\blacksquare$
