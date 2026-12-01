/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MisraCardinality
public import TopologyByExample.Theorems.Paracompactness

/-!
# Countable paracompactness obstructions for Misra's spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Cardinal Topology
namespace TopologyByExample

/-- An uncountable closed discrete row whose open enlargements accumulate at a fixed point
obstructs countable paracompactness. -/
theorem not_countablyParacompactSpace_of_uncountable_rows
    {X : Type*} [TopologicalSpace X] (r : OmegaOne → X) (a : X)
    (hc : ∀ A : Set OmegaOne, IsClosed (r '' A))
    (ha : ∀ U : Set X, IsOpen U → ¬(r ⁻¹' U).Countable → a ∈ closure U)
    (hr : Function.Injective r) : ¬CountablyParacompactSpace X := by
  classical
  have he : #(ℕ × OmegaOne) = #OmegaOne := by
    rw [mk_prod, lift_id, lift_id, mk_nat, OrdinalCardinalities.omegaOne, mul_comm]
    exact mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero
  let e : OmegaOne ≃ ℕ × OmegaOne := (Classical.choice (Cardinal.eq.mp he)).symm
  let F : ℕ → Set X := fun n ↦ r '' {α | n ≤ (e α).1}
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ hc _
  have hFa : Antitone F := by
    intro n m hnm
    exact image_mono (fun α hα ↦ hnm.trans hα)
  have hFe : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.2
    intro x hx
    obtain ⟨α, _, rfl⟩ := mem_iInter.1 hx 0
    obtain ⟨β, hβ, heq⟩ := mem_iInter.1 hx ((e α).1 + 1)
    have : β = α := hr heq
    subst β
    exact Nat.not_succ_le_self _ hβ
  intro h
  let := h
  obtain ⟨G, hGo, hFG, _, hGe⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hFc hFa hFe
  have hag : a ∈ ⋂ n, closure (G n) := by
    apply mem_iInter.2
    intro n
    apply ha _ (hGo n)
    intro hcount
    have hi : Function.Injective (fun β : OmegaOne ↦ e.symm (n, β)) := by
      intro β γ hβγ
      exact (Prod.mk.inj (e.symm.injective hβγ)).2
    have hsub : range (fun β : OmegaOne ↦ e.symm (n, β)) ⊆ r ⁻¹' G n := by
      rintro _ ⟨β, rfl⟩
      apply hFG n
      exact ⟨e.symm (n, β), by simp, rfl⟩
    have hcr := hcount.mono hsub
    exact not_countable_univ (countable_of_injective_of_countable_image hi.injOn
      (by simpa using hcr))
  rw [hGe] at hag
  exact hag

namespace MisraE0

/-- Every subset consisting of row points is closed. -/
theorem isClosed_row_image (A : Set OmegaOne) : IsClosed (row '' A) := by
  apply isOpen_compl_iff.1
  constructor
  · intro α _ s
    have he : {β | cell s α β ∉ (row '' A)ᶜ} = ∅ := by
      ext β
      simp
    change {β | cell s α β ∉ (row '' A)ᶜ}.Countable
    rw [he]
    exact countable_empty
  · intro s _
    refine ⟨⊥, fun α _ ↦ ?_⟩
    have he : {β | cell s α β ∉ (row '' A)ᶜ} = ∅ := by
      ext β
      simp
    change {β | cell s α β ∉ (row '' A)ᶜ}.Countable
    rw [he]
    exact countable_empty

/-- An open set containing uncountably many row points accumulates at either apex. -/
theorem apex_mem_closure_of_uncountable_rows {U : Set MisraE0} (hU : IsOpen U)
    (hunc : ¬(row ⁻¹' U).Countable) (s : Bool) : apex s ∈ closure U := by
  apply mem_closure_iff.2
  intro V hV hs
  obtain ⟨δ, hδ⟩ := hV.2 s hs
  have hex : ∃ α, row α ∈ U ∧ δ < α := by
    by_contra! hn
    exact hunc ((OmegaOne.countable_Iic δ).mono (fun α hα ↦ hn α hα))
  obtain ⟨α, hα, hδα⟩ := hex
  obtain ⟨β, hβU, hβV⟩ := (hU.1 α hα s).exists_mem_inter (hδ α hδα)
  exact ⟨cell s α β, hβV, hβU⟩

/-- Misra's E₀ is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace MisraE0 :=
  not_countablyParacompactSpace_of_uncountable_rows row (apex false) isClosed_row_image
    (fun _ hU hunc ↦ apex_mem_closure_of_uncountable_rows hU hunc false)
    (fun _ _ h ↦ row.inj h)

end MisraE0

namespace MisraSubspace

/-- All subsets of the retained row points are closed. -/
theorem isClosed_row_image (A : Set OmegaOne) : IsClosed (row '' A) := by
  have he : row '' A = (Subtype.val : MisraSubspace → MisraE0) ⁻¹' (MisraE0.row '' A) := by
    ext x
    constructor
    · rintro ⟨α, hα, rfl⟩
      exact ⟨α, hα, rfl⟩
    · rintro ⟨α, hα, hx⟩
      exact ⟨α, hα, Subtype.ext hx⟩
  rw [he]
  exact (MisraE0.isClosed_row_image A).preimage continuous_subtypeVal

/-- An open set with uncountably many row points accumulates at the retained apex. -/
theorem apex_mem_closure_of_uncountable_rows {U : Set MisraSubspace} (hU : IsOpen U)
    (hunc : ¬(row ⁻¹' U).Countable) : apex ∈ closure U := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
  apply mem_closure_iff.2
  intro V hV ha
  obtain ⟨Z, hZ, rfl⟩ := isOpen_induced_iff.1 hV
  obtain ⟨δ, hδ⟩ := hZ.2 false ha
  have hex : ∃ α, row α ∈ (Subtype.val : MisraSubspace → MisraE0) ⁻¹' W ∧ δ < α := by
    by_contra! hn
    exact hunc ((OmegaOne.countable_Iic δ).mono (fun α hα ↦ hn α hα))
  obtain ⟨α, hα, hδα⟩ := hex
  obtain ⟨β, hβW, hβZ⟩ := (hW.1 α hα false).exists_mem_inter (hδ α hδα)
  exact ⟨cell α β, hβZ, hβW⟩

/-- The deleted-sheet subspace is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace MisraSubspace :=
  not_countablyParacompactSpace_of_uncountable_rows row apex isClosed_row_image
    (fun _ hU hunc ↦ apex_mem_closure_of_uncountable_rows hU hunc)
    (fun _ _ h ↦ MisraE0.row.inj (congrArg Subtype.val h))

end MisraSubspace
end TopologyByExample
