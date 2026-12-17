---
name: Countable tightness of almost discrete Lindelöf spaces times countable spaces
kind: transfer
operator: product
clauses:
  - [~arg1.almost-discrete, ~arg1.lindelof, ~arg1.countable-tightness, ~arg2.countable, result.countable-tightness]
  - [~arg2.almost-discrete, ~arg2.lindelof, ~arg2.countable-tightness, ~arg1.countable, result.countable-tightness]
status: lean
lean: TopologyByExample.countablyTight_almostDiscrete_prod_countable
lean_proof: |
  ⟨fun _ _ _ _ ↦ TopologyByExample.countablyTight_almostDiscrete_prod_countable,
   fun _ _ _ _ ↦ (TopologyByExample.Homeomorph.countablyTightSpace_iff
     (Homeomorph.prodComm X Y)).mpr TopologyByExample.countablyTight_almostDiscrete_prod_countable⟩
---
## Statement

If $X$ is almost discrete, Lindelöf and countably tight, and $Y$ is
countable, then $X\times Y$ is countably tight.

## Proof

Take $(x,y)\in\overline A$. If $x$ is isolated, the countable set
$A\cap(\{x\}\times Y)$ suffices. Otherwise, for each $z\in Y$, consider
the section $A_z=\{u:(u,z)\in A\}$. If $x\in\overline{A_z}$, retain a
countable subset with $x$ in its closure. In every other section retain
the entire section, since its closure is a closed discrete subspace of a
Lindelöf space and hence countable. Every basic neighbourhood of $(x,y)$
meeting $A$ still meets the retained set in the same section. The union of
the retained sets in their respective slices is countable. $\blacksquare$
