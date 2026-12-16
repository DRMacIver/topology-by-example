---
name: 'GO-spaces are radial'
kind: implication
hypotheses: [go-space]
conclusion: radial
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.radial
cross_ids:
  pi-base: [T000216]
---
## Statement

Every GO-space is radial.

## Proof

Let $x\in\overline A\setminus A$. Then $x$ is in the closure of
the part of $A$ below $x$ or the part above it. Reverse the order if
necessary so that the first holds.

Choose a well-ordered cofinal subset of the part below $x$. For example,
enumerate that part in an auxiliary well-order and keep each point
strictly greater than every earlier point. For each $a$ the first
point at least $a$ in the enumeration is kept. Each convex neighbourhood
of $x$ contains a point of $A$ below $x$ and hence a tail of the
chosen subset. This gives the required transfinite sequence.
$\blacksquare$
