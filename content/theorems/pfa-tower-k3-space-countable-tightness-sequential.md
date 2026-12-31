---
name: Countably tight $k_3$-spaces are sequential under PFA and the tower hypothesis
kind: implication
hypotheses: [k3-space, countable-tightness]
conclusion: sequential
axioms: [pfa, tower-number-continuum]
status: lean
lean: TopologyByExample.CompactHausdorff.sequential_of_pfa_tower_kThree
lean_proof: "TopologyByExample.CompactHausdorff.sequential_of_pfa_tower_kThree (TopologyByExample.SetTheory.PFAFor.base a1) a2"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and [$\mathfrak t=\mathfrak c$](../axioms/tower-number-continuum.md). Every [countably tight](../properties/countable-tightness.md) [$k_3$-space](../properties/k3-space.md) is [sequential](../properties/sequential.md).

## Proof

Let $A \subseteq X$ be sequentially closed, and let $K \subseteq X$ be any compact Hausdorff subspace. Countable tightness passes to subspaces, so $K$ is a countably tight compact Hausdorff space. Under the Proper Forcing Axiom and $\mathfrak t = \mathfrak c$, every such space is [sequential](pfa-tower-sequential.md). The trace $A \cap K$ is sequentially closed in $K$ because the inclusion $K \hookrightarrow X$ is continuous, so $A \cap K$ is closed in $K$. Since $X$ is a $k_3$-space, $A$ is closed in $X$. $\blacksquare$
