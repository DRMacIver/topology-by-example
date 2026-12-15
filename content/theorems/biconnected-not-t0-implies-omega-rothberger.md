---
name: A space that is biconnected and not T₀ is ω-Rothberger
kind: implication
hypotheses:
- biconnected
- ~t0
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.T710
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T710 _ _ inferInstance hn h2)
---
## Statement

If a space $X$ [is biconnected](../properties/biconnected.md) and [is not T₀](../properties/t0.md), then $X$ [is ω-Rothberger](../properties/omega-rothberger.md).

## Proof

$X$ [is finite](biconnected-not-t0-implies-finite.md) and [is countable](finite-implies-countable.md). Thus $X$ [is ω-Rothberger](countable-implies-omega-rothberger.md). $\blacksquare$

## Examples

* [The Erdős star](../spaces/erdos-star/index.md) is biconnected and is not ω-Rothberger.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is biconnected and is not T₀.
* [The double pointed real line](../spaces/double-pointed-reals/index.md) is not ω-Rothberger and is not T₀.
