/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallPseudocompactSplitting
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.PseudocompactSigmaCompact

/-!
# A cardinal bound for nonscattered pseudocompact spaces

The range of the canonical map to the Stone–Čech compactification is
completely regular and still pseudocompact. Functional Hausdorffness
ensures that the map does not identify points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SmallPseudocompact

open Set Topology Cardinal

theorem scattered {X : Type*} [TopologicalSpace X] [FunctionallyHausdorffSpace X]
    [PseudocompactSpace X] (h : #X < 𝔠) : ScatteredSpace X := by
  let R := range (stoneCechUnit : X → StoneCech X)
  let f (x : X) : R := ⟨stoneCechUnit x, mem_range_self x⟩
  have hc : Continuous f := continuous_stoneCechUnit.subtype_mk _
  have hs : Function.Surjective f := by
    rintro ⟨_, x, rfl⟩
    exact ⟨x, rfl⟩
  have := PseudocompactSpace.of_surjective hc hs
  have : ScatteredSpace R := scattered_of_feeble RegularDiagonals.feeble_of_pseudocompact
    (mk_range_le.trans_lt h)
  exact ScatteredSpace.of_injective (fun _ _ he ↦
    injective_stoneCechUnit (congrArg Subtype.val he)) hc

end TopologyByExample.SmallPseudocompact
