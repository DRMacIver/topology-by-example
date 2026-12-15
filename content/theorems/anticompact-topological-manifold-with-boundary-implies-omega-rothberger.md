---
name: A space that is anticompact and a topological manifold with boundary is ω-Rothberger
kind: implication
hypotheses:
- anticompact
- topological-manifold-with-boundary
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.T708
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T708 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is anticompact](../properties/anticompact.md) and [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md), then $X$ [is ω-Rothberger](../properties/omega-rothberger.md).

## Proof

$X$ [is Hausdorff](topological-manifold-with-boundary-implies-t2.md), [is sober](t2-implies-sober.md), and [is T₀](sober-implies-t0.md). It follows that $X$ [is second countable](topological-manifold-with-boundary-implies-second-countable.md), [is first countable](second-countable-implies-first-countable.md), and [has no nontrivial convergent sequence](anticompact-implies-no-injective-convergent-sequence.md).

It follows that $X$ [is Alexandrov](first-countable-not-has-nontrivial-convergent-sequence-implies-alexandrov.md) and [is countable](t0-alexandrov-second-countable-implies-countable.md). Thus $X$ [is ω-Rothberger](countable-implies-omega-rothberger.md). $\blacksquare$

## Examples

* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is anticompact and is not ω-Rothberger.
* [The one-point space](../spaces/one-point-space/index.md) is anticompact and is a topological manifold with boundary.
* [The real line](../spaces/real-line/index.md) is not ω-Rothberger and is a topological manifold with boundary.
