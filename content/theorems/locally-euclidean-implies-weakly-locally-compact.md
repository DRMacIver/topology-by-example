---
name: A space that is locally Euclidean is weakly locally compact
kind: implication
hypotheses:
- locally-euclidean
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.a11_4
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a11_4 _ _ h1 hn)
---
## Statement

If a space $X$ [is locally Euclidean](../properties/locally-euclidean.md), then $X$ [is weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

In a Euclidean chart taking $x$ to $p$, choose a closed ball of
positive radius centred at $p$ and contained in the open chart image.
This ball is compact by the Heine–Borel theorem. Its image under the
inverse chart is compact in $X$ and contains the open neighbourhood
of $x$ corresponding to the open ball of the same radius. $\blacksquare$
