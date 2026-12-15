---
name: A space that is ω-Rothberger and rationally acyclic is strongly connected
kind: implication
hypotheses:
- omega-rothberger
- rationally-acyclic
conclusion: strongly-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T161
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T161 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is ω-Rothberger](../properties/omega-rothberger.md) and [is rationally acyclic](../properties/rationally-acyclic.md), then $X$ [is strongly connected](../properties/strongly-connected.md).

## Proof

$X$ [is connected](rationally-acyclic-implies-connected.md) and [is Rothberger](omega-rothberger-implies-rothberger.md). Thus $X$ [is strongly connected](connected-rothberger-implies-strongly-connected.md). $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is ω-Rothberger and is rationally acyclic.
* [The space of rational numbers](../spaces/rationals/index.md) is ω-Rothberger and is not strongly connected.
* [The real line](../spaces/real-line/index.md) is rationally acyclic and is not strongly connected.
