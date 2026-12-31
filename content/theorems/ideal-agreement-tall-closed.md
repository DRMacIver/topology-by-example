---
name: Tallness and closedness of finite supports
kind: general
concerns:
  properties: [countable-sets-closed, perfectly-normal]
status: lean
lean: TopologyByExample.LuzinBoolean.Ideal.closed_iff_tall
---
## Statement

Let $\mathcal I$ be an ideal of subsets of a set $J$, and give
$\mathcal P(J)$ the
[topology of agreement on $\mathcal I$](ideal-agreement-baire.md).
The set of all finite subsets of $J$ is closed if and only if the ideal
is *tall*, meaning every infinite $D\subseteq J$ contains an infinite
member of $\mathcal I$.

## Proof

A neighbourhood $N(D,A)$ misses all finite sets exactly when $D\cap A$
is infinite. Indeed, $D\cap A$ itself belongs to that neighbourhood and
every member contains it. Thus each infinite $D$ has a neighbourhood
missing all finite sets exactly when each $D$ contains an infinite
member of the ideal. $\blacksquare$
