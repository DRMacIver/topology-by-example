/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoherentChoices.Sequence
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# A uniform ultrafilter deciding all coherent sequences

Under PFA and `2^ℵ₁ = ℵ₂` the simultaneous choices generate a proper filter together
with the cocountable sets. Any ultrafilter extending this filter is uniform and
has the required decisions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function PaperOmegaStar

namespace TopologyByExample.OpenProblems.Resolved.CoherentChoices

open TopologyByExample.SetTheory TopologyByExample.DowkerAlephTwo
open PorterWoodsMonkSetTheory

/-- Extend a family whose finite intersections are all uncountable to a uniform ultrafilter. -/
theorem extend_uniform (X : Omega2 → Set W) (hX : ∀ F : Finset Omega2, ¬ (meet X F).Countable) :
    ∃ U : Ultrafilter W, (∀ S ∈ U, #S = ℵ₁) ∧ ∀ a, X a ∈ U := by
  let L : Filter W := {
    sets := {S | ∃ F : Finset Omega2, (meet X F \ S).Countable}
    univ_sets := ⟨∅, by simp⟩
    sets_of_superset := by
      rintro A B ⟨F, hf⟩ h
      exact ⟨F, hf.mono (sdiff_subset_sdiff subset_rfl h)⟩
    inter_sets := by
      rintro A B ⟨F, hf⟩ ⟨G, hg⟩
      refine ⟨F ∪ G, (hf.union hg).mono ?_⟩
      rintro x ⟨hx, hn⟩
      rcases not_and_or.mp hn with h | h
      · exact .inl ⟨fun _ hi ↦ hx _ (Finset.mem_union.mpr (.inl hi)), h⟩
      · exact .inr ⟨fun _ hi ↦ hx _ (Finset.mem_union.mpr (.inr hi)), h⟩ }
  have hL : L.NeBot := by
    apply Filter.neBot_iff.mpr
    intro he
    have h : ∅ ∈ L := he.symm ▸ Filter.mem_bot
    obtain ⟨F, hf⟩ := h
    exact hX F (by simpa using hf)
  obtain ⟨U, hu⟩ := Ultrafilter.exists_le L
  refine ⟨U, fun S hS ↦ le_antisymm ((mk_set_le S).trans_eq (mk_ord_toType _)) ?_,
    fun a ↦ hu ?_⟩
  · apply aleph_one_le_iff.mpr
    by_contra! hn
    have hc : S.Countable := mk_le_aleph0_iff.mp hn
    apply Ultrafilter.compl_notMem_iff.mpr hS
    apply hu
    exact ⟨∅, hc.mono fun _ hx ↦ Classical.byContradiction hx.2⟩
  · refine ⟨{a}, ?_⟩
    simp [meet]

/-- A uniform ultrafilter deciding every coherent sequence under the PFA model profile. -/
theorem deciding_uniform_ultrafilter
    (h : PFA ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠 ∧ 𝔠 = (aleph 2 : Cardinal.{0})) :
    CoherentSequenceDecidingUniformUltrafilterOnOmegaOneZFC := by
  have hw : #W = ℵ₁ := mk_ord_toType _
  have he : #Omega2 = #(W → Set W) := by
    rw [mk_omega2, mk_arrow, lift_id, lift_id, mk_set, ← power_mul, hw,
      mul_eq_self (aleph0_le_aleph 1), h.2.1, h.2.2, succ_aleph,
      one_add_one_eq_two]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  obtain ⟨X, hx, hf⟩ := choose_sequence h.1 e
  obtain ⟨U, hu, hX⟩ := extend_uniform X hf
  refine ⟨W, inferInstance, inferInstance, hw,
    fun α ↦ mk_le_aleph0_iff.mpr (omegaOne_iio_countable α), U, hu, fun A ha ↦ ?_⟩
  obtain ⟨a, rfl⟩ := e.surjective A
  exact ⟨X a, hX a, hx a ha⟩

end TopologyByExample.OpenProblems.Resolved.CoherentChoices
