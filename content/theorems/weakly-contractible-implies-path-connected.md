---
name: A space that is weakly contractible is path connected
kind: implication
hypotheses:
- weakly-contractible
conclusion: path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.a12_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a12_1 _ _ h1 hn)
---
## Statement

If a space $X$ [is weakly contractible](../properties/weakly-contractible.md), then $X$ [is path connected](../properties/path-connected.md).

## Proof

The zero-sphere $S^0$ consists of two isolated points. For $x,y\in X$
send these points to $x$ and $y$. This map is continuous, so weak
contractibility gives a homotopy to a constant map. Following the
first point through the homotopy and the second point through the
reversed homotopy gives a path from $x$ to $y$. $\blacksquare$
