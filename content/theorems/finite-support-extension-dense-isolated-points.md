---
name: Dense isolated points in finite support extensions
kind: transfer
operator: finite-support-extension
rule: iff-all
property: dense-isolated-points
status: lean
lean: TopologyByExample.FiniteSupportExtension.denseIsolatedPoints_iff
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
$F(X)$ has [dense isolated points](../properties/dense-isolated-points.md)
if and only if $X$ does.

## Proof

The [copy of $X$ is open](finite-support-extension-open-embedding.md),
so its isolated points are precisely the isolated points of $F(X)$
that belong to it. This gives the implication from $F(X)$ to $X$.

Conversely, let $X$ have dense isolated points. Any nonempty open
subset of $F(X)$ meeting $X$ contains an isolated point of $X$.
Any open set containing a vertex contains the
[isolated vertex of empty support](finite-support-extension-isolated.md).
$\blacksquare$
