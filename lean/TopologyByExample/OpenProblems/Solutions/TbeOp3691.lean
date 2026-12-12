/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Solutions.MaMetaLindelof.Separation

/-!
# `MA(ℵ₁)` makes normal locally compact metalindelöf spaces paracompact

Problem TBE-OP-3691 (Watson's Problem 19 in *Open Problems in Topology*) asks whether `MA(ℵ₁)`
implies that every normal, locally compact, metalindelöf Hausdorff space is paracompact.
Gruenhage and Koszmider proved that it does. The proof is an induction on the cardinality of a
point-countable open cover by sets with compact closures; the separation property
`TopologyByExample.MaMetaLindelof.SepProp`, which holds for every regular `κ > ℵ₁` in ZFC and for
`κ = ℵ₁` under `MA(ℵ₁)`, replaces collectionwise Hausdorffness in the induction.

The formalization follows the structure of their proof, with these departures:
* the point-countable refinement by open σ-compact sets with compact closures is proved directly
  by a shrinking argument (`MaMetaLindelof.Shrinking`) rather than quoted;
* the `MA(ℵ₁)` colouring uses a poset of finite coloured conditions whose countable chain
  condition is proved directly (`MaMetaLindelof.MAColoring`);
* the ZFC colouring above `ℵ₁` uses a rank argument with `ℵ₁` colours
  (`MaMetaLindelof.PointCountableColoring`);
* in the stationary case, the boundary points are first arranged into a closed discrete set, from
  which disjoint compact neighbourhoods and convergent countable sets are built
  (`MaMetaLindelof.Core`);
* the cardinal induction is adapted from the library's proof of Balogh's theorem
  (`MaMetaLindelof.Induction`).

## References

* S. Watson, *Problems I wish I could solve*, in *Open Problems in Topology* (J. van Mill,
  G. M. Reed, eds.), North-Holland, 1990, Problem 19 (the question).
* G. Gruenhage and P. Koszmider, *The Arkhangel'skiĭ–Tall problem under Martin's Axiom*,
  Fund. Math. 149 (1996), 275–285 (read in full; Main Result, metalindelöf part).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal TopologyByExample.MaMetaLindelof

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3691

/-- **Gruenhage–Koszmider.** Under `MA(ℵ₁)`, every normal, locally compact, metalindelöf
Hausdorff space is paracompact. -/
theorem proved : Opit1SetTheoretic.WatsonMaAlephOneNormalLcMetaLindelofParacompact := by
  intro hMA X _ _ _ _ hml
  obtain ⟨ι, W, hWo, -, hWcl, -, hWpc, hWcov⟩ :=
    exists_pointCountable_sigmaCompact_refinement hml {Set.univ} (by simp) (by simp)
  exact gk_induction (fun Y _ _ κ hκ hreg ↦ sepProp_of_martinsAxiom hMA Y κ hκ hreg) #ι hWo hWcl
    hWpc hWcov le_rfl hml

end TopologyByExample.OpenProblems.Solutions.TbeOp3691
