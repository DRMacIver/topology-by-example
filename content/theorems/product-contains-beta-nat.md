---
name: A product of nonempty spaces contains a copy of βℕ if either factor does
kind: transfer
operator: product
clauses:
  - [~arg1.contains-beta-nat, result.contains-beta-nat]
  - [~arg2.contains-beta-nat, result.contains-beta-nat]
conditions: [arg1.nonempty, arg2.nonempty]
axioms: []
status: lean
lean: TopologyByExample.CompactHausdorff.containsBetaNat_prod_left
lean_proof: "⟨fun _ ↦ TopologyByExample.CompactHausdorff.containsBetaNat_prod_left, fun _ ↦ TopologyByExample.CompactHausdorff.containsBetaNat_prod_right⟩"
---
## Statement

If $X$ and $Y$ are nonempty and either factor [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md),
then $X \times Y$ contains a copy of $\beta\mathbb{N}$.

## Proof

Fixing a point in the other factor embeds each factor into $X \times Y$, so any copy of
$\beta\mathbb{N}$ in $X$ or $Y$ embeds into $X \times Y$. $\blacksquare$
