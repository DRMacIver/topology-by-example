---
name: A space that has all countable subsets closed and is rationally acyclic is strongly connected
kind: implication
hypotheses:
- countable-sets-closed
- rationally-acyclic
conclusion: strongly-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.T315
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T315 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is rationally acyclic](../properties/rationally-acyclic.md), then $X$ [is strongly connected](../properties/strongly-connected.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [has torsion-free homology](totally-path-disconnected-implies-torsion-free-homology.md). It follows that $X$ [is acyclic](rationally-acyclic-torsion-free-homology-implies-acyclic.md), [has finitely generated total homology](acyclic-implies-finitely-generated-homology.md), and [is finite](totally-path-disconnected-finitely-generated-homology-implies-finite.md).

It follows that $X$ [is compact](finite-implies-compact.md), [is connected](rationally-acyclic-implies-connected.md), and [is T₁](totally-path-disconnected-implies-t1.md). It follows that $X$ [is T₀](t1-implies-t0.md) and [is scattered](finite-t0-implies-scattered.md).

Thus $X$ [is strongly connected](compact-connected-scattered-implies-strongly-connected.md). $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is rationally acyclic.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) has all countable subsets closed and is not strongly connected.
* [The real line](../spaces/real-line/index.md) is rationally acyclic and is not strongly connected.
