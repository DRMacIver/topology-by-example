/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpreadClosure.LayeredPi

/-!
# Density and π-weight after the two refinements

Testing all upper slices forces the labels of any dense set to
be cofinal. Conversely a cofinal set supplies the thresholds of
a π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

open Sapirovskii CountableModification Cardinals

variable {X P : Type} [TopologicalSpace X] {ℓ : X → P}
variable [Spread ℓ] [T1Space X] [RegularSpace X] [PerfectSpace X]
  [CountablePiWeight X]

variable [Preorder P]

omit [CountablePiWeight X] in
/-- Every dense set has cofinal labels. -/
theorem labels_cofinal [Nonempty X] {D : Set (Modified ℓ)} (hd : Dense D) :
    IsCofinal ((ℓ ∘ (tag ℓ).symm) '' D) := by
  intro p
  obtain ⟨x,-,he⟩ := Layered.exists_mem_layer (ℓ := ℓ) isOpen_univ univ_nonempty p
  obtain ⟨z,hz,h⟩ := mem_closure_iff.mp (hd (tag ℓ x)) _ (slice_open isOpen_univ p)
    ⟨mem_univ _,he.ge⟩
  exact ⟨_,mem_image_of_mem _ h,hz.2⟩

/-- A cofinal set of thresholds suffices for a π-base. -/
theorem piWeight_le_of_cofinal {κ : Cardinal} (hk : ℵ₀ ≤ κ)
    {C : Set P} (hc : IsCofinal C) (hm : #C ≤ κ) :
    piWeight (Modified ℓ) ≤ κ := by
  obtain ⟨B,hb,h⟩ := CountablePiWeight.out (X := X)
  have hB : #B ≤ κ := (mk_le_aleph0_iff.mpr h).trans hk
  refine (piWeight_le_iff hk).mpr ⟨image2 (slice ℓ) C B,⟨?_,?_⟩,
    mk_image2_le.trans ((mul_le_mul' hm hB).trans_eq (mul_eq_self hk))⟩
  · rintro _ ⟨p,-,b,h,rfl⟩
    obtain ⟨ho,hn⟩ := hb.1 b h
    obtain ⟨x,hx,he⟩ := Layered.exists_mem_layer (ℓ := ℓ) ho hn p
    exact ⟨slice_open ho p,tag ℓ x,hx,he.ge⟩
  intro U hu hn
  obtain ⟨b,hb,p,hp⟩ := refine_slice hb h hu hn
  obtain ⟨q,hq,he⟩ := hc p
  exact ⟨_,mem_image2_of_mem hq hb,fun _ hz ↦ hp ⟨hz.1,he.trans hz.2⟩⟩

/-- An exact formula for density over any nonempty ground of countable π-weight. -/
theorem density_le_iff_cofinal [Nonempty X] {κ : Cardinal} (hk : ℵ₀ ≤ κ) :
    density (Modified ℓ) ≤ κ ↔ ∃ C : Set P, IsCofinal C ∧ #C ≤ κ := by
  constructor
  · intro h
    obtain ⟨D,hd,hm⟩ := (density_le_iff hk).mp h
    exact ⟨_,labels_cofinal hd,mk_image_le.trans hm⟩
  rintro ⟨C,hc,hm⟩
  exact (density_le_piWeight _).trans (piWeight_le_of_cofinal hk hc hm)

end TopologyByExample.SpreadClosure
