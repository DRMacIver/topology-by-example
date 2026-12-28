---
name: Compact C-spaces have finite covering dimension
kind: implication
hypotheses: [compact, c-space]
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.CSpace.finiteDimensional
---
## Statement

Every [compact](../properties/compact.md) [$C$-space](../properties/c-space.md)
is [finite-dimensional](../properties/finite-dimensional.md).

## Proof

The interiors of the principal upper sets $\uparrow y$ cover the
space. By compactness there is a finite set $S$ of points such that
the interiors of $\uparrow y$ for $y\in S$ already cover the space.

Given a finite open cover, choose a member containing each $y\in S$.
An open set containing $y$ contains $\uparrow y$, so the chosen members
cover the space. Retain them and shrink the others to the empty set.
The multiplicity of this shrinking is at most $|S|$, independently of
the original cover. $\blacksquare$
