---
name: "Nullhomotopy of maps from Peano continua with real arguments"
kind: general
concerns:
  properties: [dim-at-most-one, compact, locally-connected, metrizable, connected]
status: lean
lean: TopologyByExample.CurveTests.Factors.nullhomotopic
---
## Statement

Let $A$ be a nonempty compact connected locally connected metrizable
space. Suppose that for each continuous $r:A\to S^1$ one has
$r(a)=\exp(iu(a))$ for a continuous $u:A\to\mathbb R$.
If $X$ passes the [one-dimensional compact test](compact-curve-test-homotopy.md),
every continuous $f:A\to X$ is nullhomotopic.

## Proof

Take $f\simeq ig$ through a Hausdorff space $B$ of dimension at
most one. Since $B$ is weak Hausdorff, $g:A\to B$
[factors through a dendrite](dendrite-factorisation.md).
The dendrite [contracts along its arcs](no-circle-contraction.md).
Composing gives a contraction of $ig$, hence of $f$. $\blacksquare$
