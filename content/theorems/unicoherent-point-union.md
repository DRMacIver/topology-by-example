---
name: Hereditary unicoherence across a point
kind: general
concerns:
  properties: [compact, connected]
status: lean
lean: TopologyByExample.DendroidPasting.UnicoherentIn.union
---
## Statement

Let $A,B$ be closed subsets of a space meeting in at most one point.
Suppose that within each of $A$ and $B$ the intersection of any two
compact connected sets is connected or empty. Then the same holds
within $A\cup B$.

## Proof

[Cut](connected-cut-single-point.md) the two sets at the common point.
Their intersection is connected or empty on each side. If it meets
both sides away from the common point then each original set meets
both sides there, so both must contain the common point by
connectedness. This joins the two parts. $\blacksquare$
