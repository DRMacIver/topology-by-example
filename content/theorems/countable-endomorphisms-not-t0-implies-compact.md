---
name: A space that has countably many continuous self-maps and is not T₀ is compact
kind: implication
hypotheses:
- countable-endomorphisms
- ~t0
conclusion: compact
status: lean
lean: TopologyByExample.ForbiddenTriples.T713
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T713 _ _ hn inferInstance h2)
---
## Statement

If a space $X$ [has countably many continuous self-maps](../properties/countable-endomorphisms.md) and [is not T₀](../properties/t0.md), then $X$ [is compact](../properties/compact.md).

## Proof

$X$ [is finite](countable-endomorphisms-not-finite-implies-t0.md). Thus $X$ [is compact](finite-implies-compact.md). $\blacksquare$

## Examples

* [The Kannan–Rajagopalan–Hart space](../spaces/kannan-rajagopalan-hart/index.md) is not compact and has countably many continuous self-maps.
* [The odd–even topology](../spaces/odd-even/index.md) is not compact and is not T₀.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) has countably many continuous self-maps and is not T₀.
