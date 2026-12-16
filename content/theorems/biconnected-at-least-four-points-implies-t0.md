---
name: 'Four points force separation in a biconnected space'
kind: implication
hypotheses: [biconnected, at-least-four-points]
conclusion: t0
status: lean
lean: TopologyByExample.SmallCardinalities.kolmogorov
cross_ids:
  pi-base: [T000111]
---
## Statement

Every biconnected space with at least four points is $T_0$.

## Proof

Suppose $a,b$ are distinct and belong to exactly the same open sets.
Then $\{a,b\}$ is connected, so its complement must be disconnected.
Write this complement as the disjoint union of two nonempty relatively
open sets $U,V$.

There is a retraction onto $U\cup\{a\}$ sending all other points to $a$.
Indeed, for an open set $O$ missing $a$, the inverse image of its trace
is $O\cap U$, open since $O$ misses both points. If $a\in O$, the inverse
image is $O\cup V$, again open since $O$ contains both points.
Thus $U\cup\{a\}$ is connected. So is $V\cup\{b\}$ by symmetry.
This partition contradicts biconnectedness.
$\blacksquare$
