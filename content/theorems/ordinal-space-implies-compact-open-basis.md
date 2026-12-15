---
name: 'Ordinal spaces have a basis of compact open sets'
kind: implication
hypotheses: [ordinal-space]
conclusion: compact-open-basis
status: lean
lean: TopologyByExample.OrdinalTopologySpace.compactOpenBasis
---
## Statement

Ordinal spaces have a basis of compact open sets.

## Proof

Every closed initial segment $[0,x]$ is open, since it is either the
whole space or the open ray below the next point. It is compact by
induction on $x$. Indeed, at the least point this is immediate. Otherwise
a member of any open cover containing $x$ contains $(a,x]$ for some $a<x$,
and $[0,a]$ has a finite subcover by induction.

Each $(a,x]$ is clopen and contained in the compact $[0,x]$, hence
compact. These intervals form a neighbourhood basis at $x$ when $x>0$.
At $0$ use the singleton. In particular, the space is
[locally compact](compact-open-basis-implies-locally-compact.md). $\blacksquare$
