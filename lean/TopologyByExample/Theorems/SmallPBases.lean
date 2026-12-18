/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PSpaces

/-!
# Well-ordered neighbourhood bases in small-weight P-spaces

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Cardinal Set Topology TopologicalSpace Filter

namespace TopologyByExample.RadialMore

variable {X : Type*} [TopologicalSpace X] [PSpace X]

/-- Take countable initial intersections of the basic neighbourhoods at each point. -/
theorem wellBased_of_small_basis {B : Set (Set X)} (hb : IsTopologicalBasis B)
    (hsize : #B ≤ ℵ₁) : WellBased X := by
  have h : Nonempty (B ↪ OmegaOne) := by
    rw [← lift_mk_le', lift_uzero]
    have hw : #OmegaOne = ℵ₁ := by
      change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rwa [hw, lift_aleph, Ordinal.lift_one]
  obtain ⟨e⟩ := h
  refine ⟨fun x ↦ ?_⟩
  let T := fun a : OmegaOne ↦ (e ⁻¹' Iic a) ∩ {V : B | x ∈ V.val}
  let W := fun a : OmegaOne ↦ ⋂ V ∈ T a, V.val
  refine based (B := W) ⟨hasBasis_iff.mpr ?_, ?_⟩
  · intro U
    constructor
    · intro hu
      obtain ⟨V, hv, hx, hs⟩ := hb.mem_nhds_iff.mp hu
      refine ⟨e ⟨V, hv⟩, trivial, ?_⟩
      intro y hy
      exact hs (mem_iInter₂.mp hy ⟨V, hv⟩ ⟨mem_preimage.mpr (mem_Iic.mpr le_rfl), hx⟩)
    rintro ⟨a, _, ha⟩
    have hc : (T a).Countable :=
      ((OmegaOne.countable_Iic a).preimage e.injective).mono inter_subset_left
    have ho : IsOpen (W a) := PSpace.isOpen_of_isGδ _
      (IsGδ.biInter_of_isOpen hc fun V _ ↦ hb.isOpen V.property)
    exact mem_of_superset (ho.mem_nhds (mem_iInter₂.mpr fun _ hv ↦ hv.2)) ha
  intro a b hab y hy
  exact mem_iInter₂.mpr fun V hv ↦ mem_iInter₂.mp hy V ⟨le_trans hv.1 hab, hv.2⟩

/-- CH identifies the weight bound in the catalogue with the bound above. -/
theorem wellBased_of_ch [WeightAtMostContinuum X] (h : continuum.{0} = aleph 1) :
    WellBased X := by
  obtain ⟨B, hb, hs⟩ := WeightAtMostContinuum.out (X := X)
  apply wellBased_of_small_basis hb
  have he := congrArg (lift.{_, 0}) h
  rw [lift_aleph, lift_continuum, Ordinal.lift_one] at he
  exact hs.trans_eq he

end TopologyByExample.RadialMore
