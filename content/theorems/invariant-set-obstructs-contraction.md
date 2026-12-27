---
name: Proper invariant sets obstruct contractibility
kind: general
concerns:
  properties: [contractible, path-connected]
status: lean
lean: TopologyByExample.Dendroids.not_contractible_of_invariant
---
## Statement

If a space $X$ has a nonempty proper subset $A$ such that
$f(A)\subseteq A$ for every self-map $f$ homotopic to the
identity, then $X$ is not contractible.

## Proof

If $X$ were contractible then it would be path connected.
Following a contraction by a path of constant maps gives a
homotopy from the identity to any constant map. Taking a constant
value outside $A$ contradicts the hypothesis. $\blacksquare$
