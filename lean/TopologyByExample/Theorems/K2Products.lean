/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import Mathlib.Topology.CompactOpen

/-!
# Compact probes and ordinary products

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section
namespace TopologyByExample

universe u
variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A locally compact Hausdorff factor allows the ordinary product topology.
Curry into the compact-open mapping space after testing on products of probes. -/
theorem compactlyGenerated_prod_lch_right [CompactlyGeneratedSpace X]
    [LocallyCompactSpace Y] [T2Space Y] : CompactlyGeneratedSpace (X × Y) := by
  apply compactlyGeneratedSpace_of_continuous_maps
  intro Z _ f hf
  have test {W : Type u} [TopologicalSpace W] [CompactlyGeneratedSpace W]
      (g : W → X × Y) (hg : Continuous g) : Continuous (f ∘ g) :=
    continuous_from_compactlyGeneratedSpace _ fun K _ _ _ p hp ↦
      hf K (g ∘ p) (hg.comp hp)
  let F : X → C(Y, Z) := fun x ↦
    ⟨fun y ↦ f (x, y), test (fun y ↦ (x, y)) (continuous_const.prodMk continuous_id)⟩
  have hF : Continuous F := by
    apply continuous_from_compactlyGeneratedSpace
    intro K _ _ _ p hp
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact test (fun z : K × Y ↦ (p z.1, z.2)) (hp.prodMap continuous_id)
  exact ContinuousMap.continuous_uncurry_of_continuous (⟨F, hF⟩ : C(X, C(Y, Z)))

/-- The same transfer after commuting the factors. -/
theorem compactlyGenerated_prod_lch_left [LocallyCompactSpace X] [T2Space X]
    [CompactlyGeneratedSpace Y] : CompactlyGeneratedSpace (X × Y) :=
  (Homeomorph.compactlyGenerated_iff (Homeomorph.prodComm X Y)).mpr
    compactlyGenerated_prod_lch_right

end TopologyByExample
