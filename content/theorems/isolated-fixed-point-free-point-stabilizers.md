---
name: Point stabilizers in R₀ spaces with an isolated point
kind: implication
hypotheses: [r0, has-isolated-point, at-least-three-points, ~homeomorphism-fixed-point-property]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.of_isolated
---
## Statement

Suppose $X$ is an [R₀ space](../properties/r0.md) with
[at least three points](../properties/at-least-three-points.md), one of them
[isolated](../properties/has-isolated-point.md). If $X$ admits a
[fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md),
then $X$ has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Let $p$ be isolated and $f$ a fixed-point-free homeomorphism. The singleton
$\{p\}$ is clopen, since in an R₀ space every point in its closure has
the same open neighbourhoods as $p$. In particular $X$ is disconnected.

If some point had trivial stabilizer, the
[clopen partition argument](disconnected-nonabelian-point-stabilizers.md)
would make $f$ the only nonidentity homeomorphism. But $\{f(p)\}$ is
also clopen, so the transposition exchanging $p$ and $f(p)$ is a
homeomorphism. It differs from $f$ because it fixes every third point.
$\blacksquare$
