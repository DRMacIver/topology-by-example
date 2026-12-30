---
name: 'Finitely many orbits pass to invariant subspaces'
kind: general
concerns:
  properties: [finitely-many-orbits, homogeneous]
status: lean
lean: TopologyByExample.LuzinResolution.Components.restrict_orbits
---
## Statement

Suppose $X$ has [finitely many orbits](../properties/finitely-many-orbits.md)
under its homeomorphism group. If every self-homeomorphism of $X$
carries $S\subseteq X$ into $S$, then $S$ also has finitely many
orbits under its own homeomorphism group.

## Proof

Choose a finite set $D$ meeting every orbit of $X$. For each $x\in S$
some homeomorphism $e$ of $X$ takes a point $p\in D$ to $x$.
Invariance under $e^{-1}$ gives $p\in S$ and ensures that $e$
restricts to a homeomorphism of $S$. Thus $D\cap S$ meets every
orbit of $S$. $\blacksquare$
