/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductFullGroups
public import TopologyByExample.Theorems.WeakProductSections
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Transposing a pair using only the active part and finitely many extra slots

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

open Cardinal

variable {I G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
variable {L : Set I}

theorem large_part (h : L.Infinite) {F : Set I} (hf : F.Finite) :
    AdmitsTopologicalGroupStructure (Part (base G L) (L ∪ F)) := by
  let J := L ∪ F
  let := (h.mono (subset_union_left (t := F))).to_subtype
  have hk := aleph0_le_mk_set.mpr h
  let K := (Subtype.val : J → I) ⁻¹' L
  have hc : #K = #J := by
    have hsub : L ⊆ range (Subtype.val : J → I) := fun i hi ↦ ⟨⟨i, Or.inl hi⟩, rfl⟩
    rw [mk_preimage_of_injective_of_subset_range _ _ Subtype.val_injective hsub]
    exact (mk_le_mk_of_subset subset_union_left).antisymm
      ((mk_union_le L F).trans_eq (add_eq_left hk (hf.countable.le_aleph0.trans hk)))
  have he : (fun i : J ↦ base G L i.val) = base G K := by
    funext i
    have he : baseBit L i.val = baseBit K i := by
      rw [Bool.eq_iff_iff, baseBit_true, baseBit_true]
      rfl
    exact congrArg (fun t ↦ slot t (1 : G)) he
  unfold Part
  rw [he]
  exact full_group hc

/-- Infinitely many active slots at the centre suffice for bihomogeneity. -/
theorem bihomogeneous (h : L.Infinite) : BihomogeneousSpace (Mixed G L) := by
  constructor
  intro x y
  let J := L ∪ (supp x ∪ supp y)
  let e := separateParts J (base G L)
  have ht : AdmitsTopologicalGroupStructure (Part (base G L) J) :=
    large_part h ((supp_finite x).union (supp_finite y))
  have : BihomogeneousSpace (Part (base G L) J) :=
    PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
  obtain ⟨g, hx, hy⟩ := BihomogeneousSpace.out (e x).1 (e y).1
  have he : (e x).2 = (e y).2 := by
    apply Subtype.ext
    funext i
    have hu : i.val ∉ J := i.property
    have h₁ : x.val i = base G L i := not_not.mp fun hn ↦ hu (Or.inr (Or.inl hn))
    have h₂ : y.val i = base G L i := not_not.mp fun hn ↦ hu (Or.inr (Or.inr hn))
    exact h₁.trans h₂.symm
  let f := g.prodCongr (Homeomorph.refl (Part (base G L) Jᶜ))
  refine ⟨(e.trans f).trans e.symm, ?_, ?_⟩
  · exact e.symm_apply_eq.mpr (Prod.ext hx he)
  exact e.symm_apply_eq.mpr (Prod.ext hy he.symm)

end Switch

end TopologyByExample.WeakProduct
