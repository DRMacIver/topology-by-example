---
name: A space that has all countable subsets closed and is rationally acyclic is a door space
kind: implication
hypotheses:
- countable-sets-closed
- rationally-acyclic
conclusion: door
status: lean
lean: TopologyByExample.ForbiddenTriples.T630
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T630 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has all countable subsets closed](../properties/countable-sets-closed.md) and [is rationally acyclic](../properties/rationally-acyclic.md), then $X$ [is a door space](../properties/door.md).

## Proof

$X$ [is sequentially discrete](countable-sets-closed-implies-sequentially-discrete.md), [is totally path disconnected](sequentially-discrete-implies-totally-path-disconnected.md), and [has torsion-free homology](totally-path-disconnected-implies-torsion-free-homology.md). It follows that $X$ [is acyclic](rationally-acyclic-torsion-free-homology-implies-acyclic.md), [has finitely generated total homology](acyclic-implies-finitely-generated-homology.md), and [is finite](totally-path-disconnected-finitely-generated-homology-implies-finite.md).

It follows that $X$ [is Alexandrov](finite-implies-alexandrov.md), [is T₁](totally-path-disconnected-implies-t1.md), and [is discrete](alexandrov-t1-implies-discrete.md). Thus $X$ [is a door space](discrete-implies-door.md). $\blacksquare$

## Examples

* [Misra’s $E_0$](../spaces/misra-e0/index.md) has all countable subsets closed and is not a door space.
* [The one-point space](../spaces/one-point-space/index.md) has all countable subsets closed and is rationally acyclic.
* [The real line](../spaces/real-line/index.md) is not a door space and is rationally acyclic.
