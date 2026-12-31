/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoTorusSpace
public import TopologyByExample.Theorems.AlphaFrechet
import all TopologyByExample.Theorems.AlphaFrechet

/-!
# Testing implications on connected pseudocompact spaces

After focusing a countable space at a single point the space is
normal, since every set missing that point is open. The weight is
at most the continuum. Use the extension to test implications even
with the disjoint-row premise.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.Alpha

private theorem small_weight {X : Type} [TopologicalSpace X] [Countable X] :
    Cardinals.weight X ≤ 𝔠 := by
  apply (Cardinals.weight_le_iff aleph0_le_continuum).mpr
  refine ⟨{U : Set X | IsOpen U}, isTopologicalBasis_opens, (mk_set_le _).trans ?_⟩
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero mk_le_aleph0

private theorem normal_focus {X : Type} [TopologicalSpace X] (x : X) :
    @NormalSpace X (focus x) := by
  let := focus x
  refine ⟨fun U V hu hv hd ↦ ?_⟩
  by_cases hx : x ∈ U
  · have ho : IsOpen V := fun h ↦ (disjoint_left.mp hd hx h).elim
    exact ⟨Vᶜ, V, hv.isOpen_compl, ho, disjoint_left.mp hd, Subset.rfl, disjoint_compl_left⟩
  have ho : IsOpen U := fun h ↦ (hx h).elim
  exact ⟨U, Uᶜ, ho, hu.isOpen_compl, Subset.rfl, disjoint_left.mp hd.symm, disjoint_compl_right⟩

/-- Restricting to connected pseudocompact Tychonoff spaces adds
no new implication between any two of the five α properties. -/
theorem connected_pseudocompact_test_iff {k l : Kind} :
    (∀ (X : Type) [TopologicalSpace X], Space k X → Space l X) ↔
    (∀ (Y : Type) [TopologicalSpace Y] [T35Space Y] [ConnectedSpace Y]
      [PseudocompactSpace Y], Space k Y → Space l Y) := by
  refine ⟨fun h Y _ _ _ _ ↦ h Y, fun h ↦ frechet_test_iff.mpr ?_⟩
  intro X _ t _ _ hX
  refine ⟨fun x s hs hd ↦ ?_⟩
  let := focus x
  have := @focus_t2 X t x
  have := @normal_focus X t x
  obtain ⟨Y, tY, f, hf, hT, hc, hp, he, -⟩ :=
    Torus.connected_space (small_weight (X := X))
  have hl := (he l).mp (h Y ((he k).mpr (@focus_space X t k x hX)))
  obtain ⟨A, ha, hc, hi, ht, hl⟩ := hl.out x s (fun n ↦
    ⟨(hs n).1, (hs n).2.1, (@focus_iff X t x _).mpr (hs n).2.2⟩) hd
  exact ⟨A, ha, hc, hi, (@focus_iff X t x _).mp ht, hl⟩

end TopologyByExample.Alpha
